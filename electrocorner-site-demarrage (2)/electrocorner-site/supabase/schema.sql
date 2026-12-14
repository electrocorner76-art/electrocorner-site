-- Schéma de départ ElectroCorner. À exécuter dans le SQL Editor Supabase.
create extension if not exists pgcrypto;
create type public.repair_status as enum ('Reçue','Diagnostic','Devis envoyé','Devis validé','Attente de pièces','Réparation en cours','Terminée','Expédiée / récupérée');
create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null default '',
  role text not null default 'customer' check (role in ('customer','admin')),
  created_at timestamptz not null default now()
);
create table public.repairs (
  id uuid primary key default gen_random_uuid(),
  tracking_code text unique not null,
  customer_id uuid references auth.users(id) on delete set null,
  customer_name text not null,
  customer_email text not null,
  controller_model text not null,
  service text not null,
  description text default '',
  status public.repair_status not null default 'Reçue',
  admin_notes text default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create table public.stock_items (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  category text not null default 'Autre',
  quantity integer not null default 0 check (quantity >= 0),
  alert_threshold integer not null default 2 check (alert_threshold >= 0),
  updated_at timestamptz not null default now()
);
create table public.quote_requests (
  id uuid primary key default gen_random_uuid(),
  customer_name text not null,
  customer_email text not null,
  controller_model text not null,
  service text not null,
  message text default '',
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.repairs enable row level security;
alter table public.stock_items enable row level security;
alter table public.quote_requests enable row level security;

create or replace function public.is_admin()
returns boolean language sql stable security definer set search_path = public
as $$ select exists(select 1 from public.profiles where id = auth.uid() and role = 'admin') $$;

create policy "profile owner or admin can read profiles" on public.profiles for select to authenticated using (id = auth.uid() or public.is_admin());
create policy "profile owner can update own name" on public.profiles for update to authenticated using (id = auth.uid()) with check (id = auth.uid() and role = 'customer');
create policy "customers read own repairs, admins read all" on public.repairs for select to authenticated using (customer_id = auth.uid() or public.is_admin());
create policy "admins manage repairs" on public.repairs for all to authenticated using (public.is_admin()) with check (public.is_admin());
create policy "admins manage stock" on public.stock_items for all to authenticated using (public.is_admin()) with check (public.is_admin());
create policy "admins read quote requests" on public.quote_requests for select to authenticated using (public.is_admin());
-- Public quote insertion is intentionally not enabled until CAPTCHA/rate limiting and server-side validation are configured.

create or replace function public.create_profile_for_new_user()
returns trigger language plpgsql security definer set search_path = public
as $$ begin
  insert into public.profiles(id, full_name) values (new.id, coalesce(new.raw_user_meta_data->>'full_name',''));
  return new;
end; $$;
create trigger on_auth_user_created after insert on auth.users for each row execute procedure public.create_profile_for_new_user();

-- Après création de ton compte, attribue le rôle admin depuis le SQL Editor en remplaçant l'adresse :
-- update public.profiles set role = 'admin' where id = (select id from auth.users where email = 'TON-EMAIL-ADMIN');
