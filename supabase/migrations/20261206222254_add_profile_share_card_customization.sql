insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('share-cards', 'share-cards', true, 5242880, array['image/jpeg','image/png','image/webp'])
on conflict (id) do update
set public = excluded.public,
    file_size_limit = excluded.file_size_limit,
    allowed_mime_types = excluded.allowed_mime_types;

create policy "Usuário pode enviar seu próprio Share Card"
on storage.objects for insert to authenticated
with check (
  bucket_id = 'share-cards'
  and (storage.foldername(name))[1] = (select auth.uid())::text
  and storage.filename(name) ~ '^share-card-[0-9a-f-]{36}[.](webp|png|jpeg)$'
);

create policy "Usuário pode excluir seu próprio Share Card"
on storage.objects for delete to authenticated
using (
  bucket_id = 'share-cards'
  and (storage.foldername(name))[1] = (select auth.uid())::text
  and storage.filename(name) ~ '^share-card-[0-9a-f-]{36}[.](webp|png|jpeg)$'
);

create table private.user_profile_share_cards (
  user_id uuid primary key references auth.users(id) on delete cascade,
  share_card_path text not null,
  updated_at timestamptz not null default now(),
  constraint user_profile_share_cards_path_format check (
    share_card_path ~ ('^' || user_id::text || '/share-card-[0-9a-f-]{36}[.](webp|png|jpeg)$')
  )
);

alter table private.user_profile_share_cards enable row level security;
revoke all on table private.user_profile_share_cards from public, anon, authenticated, service_role;

create or replace function private.ma_get_my_profile_share_card()
returns text
language plpgsql stable security definer set search_path = ''
as $function$
declare
  v_user_id uuid := auth.uid();
  v_path text;
begin
  if v_user_id is null then
    raise exception 'authentication_required' using errcode = '28000';
  end if;
  if not private.ma_check_current_account_access() then
    raise exception 'Conta sem permissão de acesso.' using errcode = '42501';
  end if;
  if not private.ma_user_has_active_premium(v_user_id) then
    return null;
  end if;
  select share_card_path into v_path
  from private.user_profile_share_cards
  where user_id = v_user_id;
  return v_path;
end;
$function$;

create or replace function private.ma_set_my_profile_share_card(p_share_card_path text)
returns text
language plpgsql security definer set search_path = ''
as $function$
declare
  v_user_id uuid := auth.uid();
  v_path text := nullif(trim(coalesce(p_share_card_path, '')), '');
begin
  if v_user_id is null then
    raise exception 'authentication_required' using errcode = '28000';
  end if;
  if not private.ma_check_current_account_access() then
    raise exception 'Conta sem permissão de acesso.' using errcode = '42501';
  end if;
  if not private.ma_user_has_active_premium(v_user_id) then
    raise exception 'A personalização do Share Card exige acesso Premium.' using errcode = '42501';
  end if;
  if v_path is null then
    delete from private.user_profile_share_cards where user_id = v_user_id;
    return null;
  end if;
  if v_path !~ ('^' || v_user_id::text || '/share-card-[0-9a-f-]{36}[.](webp|png|jpeg)$') then
    raise exception 'Caminho do Share Card inválido.' using errcode = '22023';
  end if;
  if not exists (
    select 1 from storage.objects o
    where o.bucket_id = 'share-cards'
      and o.name = v_path
      and o.owner_id = v_user_id::text
  ) then
    raise exception 'O arquivo do Share Card não pertence à conta autenticada.' using errcode = '42501';
  end if;
  insert into private.user_profile_share_cards(user_id, share_card_path, updated_at)
  values (v_user_id, v_path, now())
  on conflict (user_id) do update
    set share_card_path = excluded.share_card_path, updated_at = now();
  return v_path;
end;
$function$;

create or replace function private.ma_get_public_profile_share_card(p_username text)
returns text
language sql stable security definer set search_path = ''
as $function$
  select c.share_card_path
  from public.profiles p
  join private.user_profile_share_cards c on c.user_id = p.id
  where auth.uid() is not null
    and lower(p.username) = lower(trim(p_username))
    and private.ma_user_has_active_premium(p.id)
    and (
      not exists (
        select 1 from public.account_restrictions ar
        where ar.user_id = p.id and ar.restriction_type = 'pending_deletion'
      )
      or exists (
        select 1 from public.profiles viewer
        where viewer.id = auth.uid() and viewer.tipo_usuario = 'dev'
      )
    )
    and (select private.ma_check_current_account_access())
  limit 1;
$function$;

revoke all on function private.ma_get_my_profile_share_card() from public, anon, authenticated, service_role;
revoke all on function private.ma_set_my_profile_share_card(text) from public, anon, authenticated, service_role;
revoke all on function private.ma_get_public_profile_share_card(text) from public, anon, authenticated, service_role;
grant execute on function private.ma_get_my_profile_share_card() to authenticated;
grant execute on function private.ma_set_my_profile_share_card(text) to authenticated;
grant execute on function private.ma_get_public_profile_share_card(text) to authenticated;

create or replace function public.ma_get_my_profile_share_card()
returns text language sql stable security invoker set search_path = ''
as $function$ select private.ma_get_my_profile_share_card(); $function$;

create or replace function public.ma_set_my_profile_share_card(p_share_card_path text)
returns text language sql security invoker set search_path = ''
as $function$ select private.ma_set_my_profile_share_card(p_share_card_path); $function$;

create or replace function public.get_public_profile_share_card(p_username text)
returns text language sql stable security invoker set search_path = ''
as $function$ select private.ma_get_public_profile_share_card(p_username); $function$;

revoke all on function public.ma_get_my_profile_share_card() from public, anon;
revoke all on function public.ma_set_my_profile_share_card(text) from public, anon;
revoke all on function public.get_public_profile_share_card(text) from public, anon;
grant execute on function public.ma_get_my_profile_share_card() to authenticated;
grant execute on function public.ma_set_my_profile_share_card(text) to authenticated;
grant execute on function public.get_public_profile_share_card(text) to authenticated;
