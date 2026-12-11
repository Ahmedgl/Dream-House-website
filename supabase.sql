-- DREAM HOUSE | Supabase setup
-- Run this entire script once in Supabase SQL Editor.
-- Data access is restricted to authenticated Supabase users. Disable public sign-ups in Auth settings.

create table if not exists public.dh_properties (
  id text primary key,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

create table if not exists public.dh_clients (
  id text primary key,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.dh_properties enable row level security;
alter table public.dh_clients enable row level security;

drop policy if exists "dh_properties_authenticated_access" on public.dh_properties;
create policy "dh_properties_authenticated_access"
on public.dh_properties for all to authenticated
using (true) with check (true);

drop policy if exists "dh_clients_authenticated_access" on public.dh_clients;
create policy "dh_clients_authenticated_access"
on public.dh_clients for all to authenticated
using (true) with check (true);

create or replace function public.dh_set_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists dh_properties_updated_at on public.dh_properties;
create trigger dh_properties_updated_at
before update on public.dh_properties
for each row execute function public.dh_set_updated_at();

drop trigger if exists dh_clients_updated_at on public.dh_clients;
create trigger dh_clients_updated_at
before update on public.dh_clients
for each row execute function public.dh_set_updated_at();

-- Public read is used only for property photos embedded in brochures.
-- Upload/change/delete remain restricted to signed-in users.
insert into storage.buckets (id, name, public)
values ('dh-property-images', 'dh-property-images', true)
on conflict (id) do update set public = true;

drop policy if exists "dh_property_images_public_read" on storage.objects;
create policy "dh_property_images_public_read"
on storage.objects for select
using (bucket_id = 'dh-property-images');

drop policy if exists "dh_property_images_auth_insert" on storage.objects;
create policy "dh_property_images_auth_insert"
on storage.objects for insert to authenticated
with check (bucket_id = 'dh-property-images');

drop policy if exists "dh_property_images_auth_update" on storage.objects;
create policy "dh_property_images_auth_update"
on storage.objects for update to authenticated
using (bucket_id = 'dh-property-images')
with check (bucket_id = 'dh-property-images');

drop policy if exists "dh_property_images_auth_delete" on storage.objects;
create policy "dh_property_images_auth_delete"
on storage.objects for delete to authenticated
using (bucket_id = 'dh-property-images');
