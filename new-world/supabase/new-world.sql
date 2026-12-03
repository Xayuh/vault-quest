-- Vault Quest: A New World — accounts, friends, mailbox and cloud saves.
-- Adds to the same Supabase project and docs table as Vault Quest. Safe to run again.
-- Paste all of it into Supabase → SQL Editor → New query → Run.
--
-- Collections (doc paths):
--   nwp/<user id>          public profile: name, friend code, level, last seen (anyone signed in can read)
--   nwsave/<user id>       cloud save (only that player)
--   nwf/<id a>_<id b>      friendship between two players (only those two; written through the functions below)
--   nwm/<id>               message between friends (sender + recipient)

-- are these two players friends?
create or replace function public.nw_is_friend(other text) returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.docs
    where path = 'nwf/' || least(auth.uid()::text, other) || '_' || greatest(auth.uid()::text, other)
      and data->>'status' = 'accepted')
$$;

-- read
drop policy if exists nw_read on public.docs;
create policy nw_read on public.docs for select to authenticated using (
     coll = 'nwp'
  or path = 'nwsave/' || auth.uid()
  or (coll = 'nwf' and (data->>'a' = auth.uid()::text or data->>'b' = auth.uid()::text))
  or (coll = 'nwm' and (data->>'to' = auth.uid()::text or owner = auth.uid()))
);

-- write your own profile/save; message only your friends
drop policy if exists nw_insert on public.docs;
create policy nw_insert on public.docs for insert to authenticated with check (
     path = 'nwp/' || auth.uid()
  or path = 'nwsave/' || auth.uid()
  or (regexp_replace(path, '/[^/]+$', '') = 'nwm'
      and data->>'from' = auth.uid()::text
      and length(coalesce(data->>'body','')) <= 600
      and public.nw_is_friend(data->>'to'))
);

drop policy if exists nw_update on public.docs;
create policy nw_update on public.docs for update to authenticated
  using (
       path = 'nwp/' || auth.uid()
    or path = 'nwsave/' || auth.uid()
    or (coll = 'nwm' and data->>'to' = auth.uid()::text)        -- recipient marks it read
  )
  with check (
       path = 'nwp/' || auth.uid()
    or path = 'nwsave/' || auth.uid()
    or (coll = 'nwm' and data->>'to' = auth.uid()::text)
  );

drop policy if exists nw_delete on public.docs;
create policy nw_delete on public.docs for delete to authenticated using (
     (coll = 'nwm' and (owner = auth.uid() or data->>'to' = auth.uid()::text))
);

-- friend requests go through these functions so nobody can accept on someone else's behalf

-- send a request by friend code. Returns 'sent', 'accepted' (they had already asked you), 'already', 'self' or 'notfound'
create or replace function public.nw_friend_request(code text) returns text
language plpgsql security definer set search_path = public as $$
declare me text := auth.uid()::text; other text; p text; cur jsonb; myname text; othername text;
begin
  if me is null then return 'notfound'; end if;
  select split_part(path,'/',2), data->>'name' into other, othername from docs
    where coll = 'nwp' and upper(data->>'code') = upper(trim(code)) limit 1;
  if other is null then return 'notfound'; end if;
  if other = me then return 'self'; end if;
  select data->>'name' into myname from docs where path = 'nwp/' || me;
  p := 'nwf/' || least(me, other) || '_' || greatest(me, other);
  select data into cur from docs where path = p;
  if cur is null then
    insert into docs(path, coll, owner, data) values (p, 'nwf', auth.uid(),
      jsonb_build_object('a', least(me, other), 'b', greatest(me, other), 'from', me, 'status', 'pending',
                         'names', jsonb_build_object(me, coalesce(myname,'?'), other, coalesce(othername,'?')), 't', extract(epoch from now())*1000));
    return 'sent';
  elsif cur->>'status' = 'accepted' then return 'already';
  elsif cur->>'from' <> me then
    update docs set data = cur || jsonb_build_object('status','accepted') where path = p; return 'accepted';
  else return 'already'; end if;
end $$;

create or replace function public.nw_friend_accept(other text) returns boolean
language plpgsql security definer set search_path = public as $$
declare me text := auth.uid()::text; p text := 'nwf/' || least(me, other) || '_' || greatest(me, other);
begin
  update docs set data = data || jsonb_build_object('status','accepted')
    where path = p and data->>'status' = 'pending' and data->>'from' = other;
  return found;
end $$;

-- decline a request or remove a friend
create or replace function public.nw_friend_remove(other text) returns boolean
language plpgsql security definer set search_path = public as $$
declare me text := auth.uid()::text;
begin
  delete from docs where path = 'nwf/' || least(me, other) || '_' || greatest(me, other);
  return found;
end $$;

revoke execute on function public.nw_friend_request(text), public.nw_friend_accept(text), public.nw_friend_remove(text), public.nw_is_friend(text) from public, anon;
grant execute on function public.nw_friend_request(text), public.nw_friend_accept(text), public.nw_friend_remove(text), public.nw_is_friend(text) to authenticated;

create index if not exists docs_nwp_code_idx on public.docs ((upper(data->>'code'))) where coll = 'nwp';
