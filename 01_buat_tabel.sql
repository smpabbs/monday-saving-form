-- ====================================================================
-- 01_buat_tabel.sql
-- TABLE BARU untuk form Monday Saving — TERPISAH dari project utama
-- Copy-paste ke Supabase Dashboard > SQL Editor > RUN
-- ====================================================================

-- Buat tabel untuk menampung data form
create table public.form_monday_saving (
  id            uuid primary key default gen_random_uuid(),
  unit_id       uuid not null,
  unit_nama     text not null,
  jenjang       text not null,
  kota          text not null,
  kelas         text not null,
  wali_nama     text not null,
  wali_wa       text not null,
  jumlah_siswa  integer not null,
  total_rp      numeric(12,2) not null default 0,
  created_at    timestamptz not null default now()
);

-- Index untuk sorting/filter recap
create index idx_fms_kota on public.form_monday_saving (kota);
create index idx_fms_jenjang on public.form_monday_saving (jenjang);
create index idx_fms_created on public.form_monday_saving (created_at desc);

-- Aktifkan RLS
alter table public.form_monday_saving enable row level security;

-- Izinkan publik INSERT (via form)
create policy "fms_insert_publik"
  on public.form_monday_saving for insert
  with check (true);

-- Izinkan publik SELECT (via halaman recap)
create policy "fms_select_publik"
  on public.form_monday_saving for select
  using (true);

-- Izinkan publik DELETE (kalau mau hapus data demo nanti)
create policy "fms_delete_publik"
  on public.form_monday_saving for delete
  using (true);

-- ====================================================================
-- SELESAI. Setelah ini, deploy index.html + recap.html ke GitHub Pages.
-- ====================================================================
