-- Vault Quest: A New World — player guilds.
-- Run AFTER new-world.sql. Adds to the same docs table. Safe to run again.
-- Paste all of it into Supabase → SQL Editor → New query → Run.
--
-- Collections (doc paths):
--   nwg/<guild id>            the guild: name, tag, color, emblem, leader, motto (anyone signed in can read)
--   nwgm/<user id>            a player's membership: guild id, role (leader/officer/member), name, level, last seen
--   nwgi/<guild id>_<user id> an invite to join (the invited player and that guild's members can read)
--   nwgb/<id>                 a post on the guild board (members of that guild only)
-- Everything except board posts is written through the functions below, so nobody can
-- make themselves leader, join without an invite, or edit another guild.

-- my guild id / my role (null when not in a guild)
create or replace function public.nw_my_guild() returns text
language sql stable security definer set search_path = public as $fn$
  select data->>'g' from public.docs where path = 'nwgm/' || auth.uid()::text
$fn$;
create or replace function public.nw_my_role() returns text
language sql stable security definer set search_path = public as $fn$
  select data->>'role' from public.docs where path = 'nwgm/' || auth.uid()::text
$fn$;
create or replace function public.nw_guild_count(gid text) returns int
language sql stable security definer set search_path = public as $fn$
  select count(*)::int from public.docs where coll = 'nwgm' and data->>'g' = gid
$fn$;

-- read
drop policy if exists nwg_read on public.docs;
create policy nwg_read on public.docs for select to authenticated using (
     coll in ('nwg','nwgm')
  or (coll = 'nwgi' and (data->>'to' = auth.uid()::text or data->>'g' = public.nw_my_guild()))
  or (coll = 'nwgb' and data->>'g' = public.nw_my_guild())
);

-- members post on their own guild's board
drop policy if exists nwg_insert on public.docs;
create policy nwg_insert on public.docs for insert to authenticated with check (
  coll = 'nwgb' and path like 'nwgb/%'
  and data->>'from' = auth.uid()::text
  and data->>'g' = public.nw_my_guild()
  and length(coalesce(data->>'body','')) <= 300
);

-- authors delete their posts; leaders and officers can delete any post on their board
drop policy if exists nwg_delete on public.docs;
create policy nwg_delete on public.docs for delete to authenticated using (
  coll = 'nwgb' and (data->>'from' = auth.uid()::text
    or (data->>'g' = public.nw_my_guild() and public.nw_my_role() in ('leader','officer')))
);

-- found a guild. Returns the new guild id, or 'err:in_guild' / 'err:bad_name' / 'err:bad_tag' / 'err:taken'
create or replace function public.nw_guild_create(gname text, gtag text, gcolor text, gemblem int) returns text
language plpgsql security definer set search_path = public as $fn$
declare me text := auth.uid()::text; gid text; myname text; mylvl int;
begin
  if me is null then return 'err:auth'; end if;
  if public.nw_my_guild() is not null then return 'err:in_guild'; end if;
  gname := btrim(gname); gtag := upper(btrim(gtag));
  if length(gname) < 3 or length(gname) > 22 then return 'err:bad_name'; end if;
  if length(gtag) < 2 or length(gtag) > 4 or gtag ~ '[^A-Z0-9]' then return 'err:bad_tag'; end if;
  if length(coalesce(gcolor,'')) <> 7 or gcolor !~ '^#[0-9a-fA-F]{6}' then gcolor := '#c9953e'; end if;
  if exists (select 1 from docs where coll = 'nwg' and (lower(data->>'name') = lower(gname) or data->>'tag' = gtag)) then return 'err:taken'; end if;
  select data->>'name', coalesce((data->>'lvl')::int,1) into myname, mylvl from docs where path = 'nwp/' || me;
  gid := 'g' || substr(md5(random()::text || clock_timestamp()::text), 1, 12);
  insert into docs(path, coll, owner, data) values ('nwg/' || gid, 'nwg', auth.uid(),
    jsonb_build_object('name', gname, 'tag', gtag, 'color', gcolor, 'emblem', coalesce(gemblem,0), 'leader', me, 'motto', '',
                       'created', extract(epoch from now())*1000));
  insert into docs(path, coll, owner, data) values ('nwgm/' || me, 'nwgm', auth.uid(),
    jsonb_build_object('g', gid, 'role', 'leader', 'name', coalesce(myname,'?'), 'lvl', coalesce(mylvl,1), 'joined', extract(epoch from now())*1000, 't', extract(epoch from now())*1000));
  return gid;
end $fn$;

-- invite a friend. Returns 'sent', 'norole', 'notfriend', 'inguild' or 'full'
create or replace function public.nw_guild_invite(other text) returns text
language plpgsql security definer set search_path = public as $fn$
declare me text := auth.uid()::text; gid text := public.nw_my_guild(); g jsonb; myname text;
begin
  if gid is null or public.nw_my_role() not in ('leader','officer') then return 'norole'; end if;
  if not public.nw_is_friend(other) then return 'notfriend'; end if;
  if exists (select 1 from docs where path = 'nwgm/' || other) then return 'inguild'; end if;
  if public.nw_guild_count(gid) >= 30 then return 'full'; end if;
  select data into g from docs where path = 'nwg/' || gid;
  select data->>'name' into myname from docs where path = 'nwgm/' || me;
  insert into docs(path, coll, owner, data) values ('nwgi/' || gid || '_' || other, 'nwgi', auth.uid(),
    jsonb_build_object('g', gid, 'to', other, 'from', me, 'fromName', coalesce(myname,'?'), 'gname', g->>'name', 'gtag', g->>'tag',
                       'color', g->>'color', 'emblem', g->'emblem', 't', extract(epoch from now())*1000))
  on conflict (path) do update set data = excluded.data;
  return 'sent';
end $fn$;

-- accept an invite. Returns 'joined', 'noinvite', 'inguild', 'gone' or 'full'
create or replace function public.nw_guild_accept(gid text) returns text
language plpgsql security definer set search_path = public as $fn$
declare me text := auth.uid()::text; myname text; mylvl int;
begin
  if me is null then return 'noinvite'; end if;
  if not exists (select 1 from docs where path = 'nwgi/' || gid || '_' || me) then return 'noinvite'; end if;
  if public.nw_my_guild() is not null then return 'inguild'; end if;
  if not exists (select 1 from docs where path = 'nwg/' || gid) then
    delete from docs where path = 'nwgi/' || gid || '_' || me; return 'gone'; end if;
  if public.nw_guild_count(gid) >= 30 then return 'full'; end if;
  select data->>'name', coalesce((data->>'lvl')::int,1) into myname, mylvl from docs where path = 'nwp/' || me;
  insert into docs(path, coll, owner, data) values ('nwgm/' || me, 'nwgm', auth.uid(),
    jsonb_build_object('g', gid, 'role', 'member', 'name', coalesce(myname,'?'), 'lvl', coalesce(mylvl,1), 'joined', extract(epoch from now())*1000, 't', extract(epoch from now())*1000));
  delete from docs where coll = 'nwgi' and data->>'to' = me;
  return 'joined';
end $fn$;

create or replace function public.nw_guild_decline(gid text) returns boolean
language plpgsql security definer set search_path = public as $fn$
begin
  delete from docs where path = 'nwgi/' || gid || '_' || auth.uid()::text; return found;
end $fn$;

-- officers and leaders can take back an invite they sent
create or replace function public.nw_guild_uninvite(other text) returns boolean
language plpgsql security definer set search_path = public as $fn$
declare gid text := public.nw_my_guild();
begin
  if gid is null or public.nw_my_role() not in ('leader','officer') then return false; end if;
  delete from docs where path = 'nwgi/' || gid || '_' || other; return found;
end $fn$;

-- leave. A leaving leader hands the guild to the longest-serving officer (or member).
-- The last one out closes the guild. Returns 'left' or 'closed'
create or replace function public.nw_guild_leave() returns text
language plpgsql security definer set search_path = public as $fn$
declare me text := auth.uid()::text; gid text := public.nw_my_guild(); role text := public.nw_my_role(); heir text;
begin
  if gid is null then return 'left'; end if;
  delete from docs where path = 'nwgm/' || me;
  if role = 'leader' then
    select split_part(path,'/',2) into heir from docs where coll = 'nwgm' and data->>'g' = gid
      order by (data->>'role' = 'officer') desc, (data->>'joined')::numeric asc limit 1;
    if heir is null then
      delete from docs where path = 'nwg/' || gid;
      delete from docs where coll in ('nwgi','nwgb') and data->>'g' = gid;
      return 'closed';
    end if;
    update docs set data = data || jsonb_build_object('role','leader') where path = 'nwgm/' || heir;
    update docs set data = data || jsonb_build_object('leader', heir) where path = 'nwg/' || gid;
  end if;
  return 'left';
end $fn$;

-- remove a member. Leaders can remove anyone; officers can remove members only
create or replace function public.nw_guild_kick(other text) returns boolean
language plpgsql security definer set search_path = public as $fn$
declare gid text := public.nw_my_guild(); role text := public.nw_my_role(); theirs jsonb;
begin
  if gid is null or other = auth.uid()::text then return false; end if;
  select data into theirs from docs where path = 'nwgm/' || other;
  if theirs is null or theirs->>'g' <> gid then return false; end if;
  if not (role = 'leader' or (role = 'officer' and theirs->>'role' = 'member')) then return false; end if;
  delete from docs where path = 'nwgm/' || other; return true;
end $fn$;

-- leader only: make someone 'officer' or 'member', or hand over 'leader' (you become an officer)
create or replace function public.nw_guild_setrole(other text, newrole text) returns boolean
language plpgsql security definer set search_path = public as $fn$
declare me text := auth.uid()::text; gid text := public.nw_my_guild();
begin
  if gid is null or public.nw_my_role() <> 'leader' or other = me then return false; end if;
  if newrole not in ('leader','officer','member') then return false; end if;
  if not exists (select 1 from docs where path = 'nwgm/' || other and data->>'g' = gid) then return false; end if;
  update docs set data = data || jsonb_build_object('role', newrole) where path = 'nwgm/' || other;
  if newrole = 'leader' then
    update docs set data = data || jsonb_build_object('role','officer') where path = 'nwgm/' || me;
    update docs set data = data || jsonb_build_object('leader', other) where path = 'nwg/' || gid;
  end if;
  return true;
end $fn$;

-- leaders and officers set the motto
create or replace function public.nw_guild_motto(txt text) returns boolean
language plpgsql security definer set search_path = public as $fn$
declare gid text := public.nw_my_guild();
begin
  if gid is null or public.nw_my_role() not in ('leader','officer') then return false; end if;
  update docs set data = data || jsonb_build_object('motto', left(btrim(coalesce(txt,'')), 80)) where path = 'nwg/' || gid;
  return true;
end $fn$;

-- keep my name, level and "last seen" fresh on the roster
create or replace function public.nw_guild_touch(myname text, mylvl int) returns boolean
language plpgsql security definer set search_path = public as $fn$
begin
  update docs set data = data || jsonb_build_object('name', left(coalesce(myname,'?'),16), 'lvl', greatest(1, least(coalesce(mylvl,1), 999)),
    't', extract(epoch from now())*1000) where path = 'nwgm/' || auth.uid()::text;
  return found;
end $fn$;

revoke execute on function public.nw_my_guild(), public.nw_my_role(), public.nw_guild_count(text),
  public.nw_guild_create(text,text,text,int), public.nw_guild_invite(text), public.nw_guild_accept(text), public.nw_guild_decline(text),
  public.nw_guild_uninvite(text), public.nw_guild_leave(), public.nw_guild_kick(text), public.nw_guild_setrole(text,text),
  public.nw_guild_motto(text), public.nw_guild_touch(text,int) from public, anon;
grant execute on function public.nw_my_guild(), public.nw_my_role(), public.nw_guild_count(text),
  public.nw_guild_create(text,text,text,int), public.nw_guild_invite(text), public.nw_guild_accept(text), public.nw_guild_decline(text),
  public.nw_guild_uninvite(text), public.nw_guild_leave(), public.nw_guild_kick(text), public.nw_guild_setrole(text,text),
  public.nw_guild_motto(text), public.nw_guild_touch(text,int) to authenticated;

create index if not exists docs_nwgm_g_idx on public.docs ((data->>'g')) where coll in ('nwgm','nwgi','nwgb');

-- ===================== Guild XP and the weekly goal (stage 3) =====================
-- Members send small batches: monsters defeated (counts toward the weekly goal) and guild XP
-- (from daily quests). Caps per member per day keep it fair: 300 XP and 600 defeats.
create or replace function public.nw_guild_contrib(kills int, xp int) returns jsonb
language plpgsql security definer set search_path = public as $fn$
declare me text := auth.uid()::text; gid text := public.nw_my_guild(); m jsonb; g jsonb;
  today text := to_char(now() at time zone 'utc','YYYY-MM-DD'); wk text := to_char(now() at time zone 'utc','IYYY-IW');
  dxp int; dk int; gx int; gk int;
begin
  if gid is null then return null; end if;
  select data into m from docs where path = 'nwgm/' || me;
  dxp := case when m->>'dday' = today then coalesce((m->>'dxp')::int,0) else 0 end;
  dk  := case when m->>'dday' = today then coalesce((m->>'dk')::int,0) else 0 end;
  gx := least(greatest(coalesce(xp,0),0), 100, greatest(0, 300 - dxp));
  gk := least(greatest(coalesce(kills,0),0), 200, greatest(0, 600 - dk));
  update docs set data = data || jsonb_build_object('dday', today, 'dxp', dxp + gx, 'dk', dk + gk, 'wk', wk,
      'wkk', (case when data->>'wk' = wk then coalesce((data->>'wkk')::int,0) else 0 end) + gk,
      'gxp', coalesce((data->>'gxp')::int,0) + gx)
    where path = 'nwgm/' || me;
  update docs set data = data || jsonb_build_object('xp', coalesce((data->>'xp')::int,0) + gx, 'wk', wk,
      'wkp', (case when data->>'wk' = wk then coalesce((data->>'wkp')::int,0) else 0 end) + gk)
    where path = 'nwg/' || gid returning data into g;
  return jsonb_build_object('xp', g->'xp', 'wk', g->'wk', 'wkp', g->'wkp');
end $fn$;

-- the weekly goal is 100 defeats per member (at least 300). Each member claims the reward once a week.
-- Returns 'ok', 'notyet' or 'claimed'
create or replace function public.nw_guild_weekclaim() returns text
language plpgsql security definer set search_path = public as $fn$
declare me text := auth.uid()::text; gid text := public.nw_my_guild(); g jsonb; m jsonb;
  wk text := to_char(now() at time zone 'utc','IYYY-IW'); goal int;
begin
  if gid is null then return 'notyet'; end if;
  select data into g from docs where path = 'nwg/' || gid;
  select data into m from docs where path = 'nwgm/' || me;
  goal := greatest(300, 100 * public.nw_guild_count(gid));
  if coalesce(g->>'wk','') <> wk or coalesce((g->>'wkp')::int,0) < goal then return 'notyet'; end if;
  if m->>'wclaim' = wk then return 'claimed'; end if;
  update docs set data = data || jsonb_build_object('wclaim', wk) where path = 'nwgm/' || me;
  return 'ok';
end $fn$;

revoke execute on function public.nw_guild_contrib(int,int), public.nw_guild_weekclaim() from public, anon;
grant execute on function public.nw_guild_contrib(int,int), public.nw_guild_weekclaim() to authenticated;

-- ===================== Guild raid boss (stage 4) =====================
-- One shared boss per guild per week. Each member gets 3 attempts a day. An attempt sends a score:
-- 1000 = one full health bar of the boss at your own level (capped at 5000 per attempt).
-- The boss has 15,000 points of health per member (at least 30,000). When it falls, everyone who
-- hit it that week can claim the raid reward once.
create or replace function public.nw_guild_raid_hit(pts int) returns jsonb
language plpgsql security definer set search_path = public as $fn$
declare me text := auth.uid()::text; gid text := public.nw_my_guild(); m jsonb; g jsonb;
  today text := to_char(now() at time zone 'utc','YYYY-MM-DD'); wk text := to_char(now() at time zone 'utc','IYYY-IW');
  hits int; p int; hp int; dmg int;
begin
  if gid is null then return jsonb_build_object('err','noguild'); end if;
  select data into m from docs where path = 'nwgm/' || me;
  hits := case when m->>'rday' = today then coalesce((m->>'rhits')::int,0) else 0 end;
  if hits >= 3 then return jsonb_build_object('err','nohits'); end if;
  p := least(greatest(coalesce(pts,0),0), 5000);
  select data into g from docs where path = 'nwg/' || gid;
  if coalesce(g->>'rwk','') = wk then hp := coalesce((g->>'rhp')::int, 30000); dmg := coalesce((g->>'rdmg')::int,0);
  else hp := greatest(30000, 15000 * public.nw_guild_count(gid)); dmg := 0; end if;
  dmg := least(hp, dmg + p);
  update docs set data = data || jsonb_build_object('rwk', wk, 'rhp', hp, 'rdmg', dmg) where path = 'nwg/' || gid;
  update docs set data = data || jsonb_build_object('rday', today, 'rhits', hits + 1,
      'rpts', (case when data->>'rwk' = wk then coalesce((data->>'rpts')::int,0) else 0 end) + p, 'rwk', wk)
    where path = 'nwgm/' || me;
  return jsonb_build_object('hp', hp, 'dmg', dmg, 'hits', hits + 1, 'rwk', wk);
end $fn$;

-- claim once a week after the boss falls, if you hit it. Returns 'ok', 'notyet', 'nohit' or 'claimed'
create or replace function public.nw_guild_raidclaim() returns text
language plpgsql security definer set search_path = public as $fn$
declare me text := auth.uid()::text; gid text := public.nw_my_guild(); g jsonb; m jsonb;
  wk text := to_char(now() at time zone 'utc','IYYY-IW');
begin
  if gid is null then return 'notyet'; end if;
  select data into g from docs where path = 'nwg/' || gid;
  select data into m from docs where path = 'nwgm/' || me;
  if coalesce(g->>'rwk','') <> wk or coalesce((g->>'rdmg')::int,0) < coalesce((g->>'rhp')::int,1) then return 'notyet'; end if;
  if coalesce(m->>'rwk','') <> wk or coalesce((m->>'rpts')::int,0) <= 0 then return 'nohit'; end if;
  if m->>'rclaim' = wk then return 'claimed'; end if;
  update docs set data = data || jsonb_build_object('rclaim', wk) where path = 'nwgm/' || me;
  return 'ok';
end $fn$;

revoke execute on function public.nw_guild_raid_hit(int), public.nw_guild_raidclaim() from public, anon;
grant execute on function public.nw_guild_raid_hit(int), public.nw_guild_raidclaim() to authenticated;
