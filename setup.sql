-- Jalankan sekali di Supabase: SQL Editor > New query > paste > Run

create table profiles (
  id uuid primary key references auth.users on delete cascade,
  email text,
  nama text,
  role text not null default 'guru' check (role in ('admin','bk','guru','osis'))
);

create table pelanggaran (
  id bigint generated always as identity primary key,
  tanggal date not null,
  nama text not null,
  kelas text not null,
  jenis text not null,
  keterangan text,
  pencatat uuid default auth.uid(),
  pencatat_nama text,
  created_at timestamptz default now()
);

alter table profiles enable row level security;
alter table pelanggaran enable row level security;

create function my_role() returns text language sql security definer stable
set search_path = public as $$ select role from profiles where id = auth.uid() $$;

create function handle_new_user() returns trigger language plpgsql security definer
set search_path = public as $$
begin
  insert into profiles(id, email, nama) values (new.id, new.email, split_part(new.email,'@',1));
  return new;
end $$;

create trigger on_signup after insert on auth.users
for each row execute function handle_new_user();

-- Profil: tiap orang lihat profilnya sendiri, admin lihat dan ubah semua
create policy "lihat profil" on profiles for select using (id = auth.uid() or my_role() = 'admin');
create policy "admin ubah profil" on profiles for update using (my_role() = 'admin');

-- Pelanggaran: guru/OSIS/admin boleh input; admin dan BK lihat semua; hanya admin boleh ubah/hapus
create policy "input" on pelanggaran for insert
  with check (my_role() in ('admin','guru','osis') and pencatat = auth.uid());
create policy "lihat" on pelanggaran for select
  using (my_role() in ('admin','bk') or pencatat = auth.uid());
create policy "admin ubah" on pelanggaran for update using (my_role() = 'admin');
create policy "admin hapus" on pelanggaran for delete using (my_role() = 'admin');
