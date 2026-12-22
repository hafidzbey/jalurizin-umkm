<p align="center">
  <img src="assets/logo.svg" alt="JalurIzin UMKM logo" width="640">
</p>

<h1 align="center">JalurIzin UMKM</h1>
<p align="center"><strong>Urutan izin usaha, jelas langkah demi langkah.</strong></p>
<p align="center">
  <img alt="Status" src="https://img.shields.io/badge/status-planned%20wave%203-1E3A8A">
  <img alt="Founder" src="https://img.shields.io/badge/founder-Abdulloh%20Hafidz-111827">
</p>

## Status

**Planned — Wave 3, belum dibangun.** Repo ini berisi logo, brand detail, dan rencana produk. Ini panduan informasi, bukan jasa pengurusan izin. Belum ada user atau penjualan.

Repo ini saat ini berisi logo, brand detail, dan rencana produk. Kode menyusul setelah tahap build/QA produk ini selesai — tidak ada fitur yang diklaim live.

## Masalah

Syarat legalitas UMKM tersebar di banyak situs pemerintah. Urutan langkah NIB, PIRT, sertifikat halal, dan BPOM tidak jelas, pemilik usaha takut salah dan ditolak, sementara calo mahal.

## Untuk siapa

Pemilik UMKM makanan/minuman dan produk rumahan yang mau naik kelas ke ritel dan marketplace.

## Flow MVP

1. Jawab profil usaha: jenis produk, skala, target jualan.
2. Roadmap langkah berurutan sesuai profil.
3. Dokumen yang disiapkan dan estimasi biaya resmi per langkah.
4. Checklist progres sampai izin terbit.

## Fitur & arah produk

- Roadmap per profil usaha, bukan daftar syarat generik.
- Sumber resmi dan tanggal verifikasi di setiap langkah.
- Checklist dokumen yang bisa dicentang.

## Roadmap

- [ ] Roadmap tiga jalur pertama: NIB, PIRT, halal — data terverifikasi manual.
- [ ] Paket lengkap berbayar dan upsell pendampingan dokumen.
- [ ] Pembaruan berkala mengikuti perubahan regulasi.

## Catatan stack produk ini

Belum ada kode. Target: mesin roadmap berbasis aturan dari data regulasi terverifikasi, checklist progres per usaha.

## Tech Stack & Architecture

> Status jujur: bagian ini adalah **arsitektur target / rencana integrasi**. Kode di repo ini belum tentu sudah memakai stack di bawah — lihat bagian Status untuk kondisi sebenarnya. Tidak ada klaim integrasi yang belum terjadi.

| Lapisan | Pilihan target | Catatan |
|---|---|---|
| Frontend | Next.js + TypeScript | App Router, server components bila cocok |
| UI | shadcn/ui + Tailwind CSS | Komponen dimiliki sendiri di repo, bukan black box |
| Autentikasi | Better Auth (pilihan utama) | Clerk dicatat sebagai alternatif bila kebutuhan berubah |
| Backend & data | Supabase (Postgres + Storage) | Row Level Security wajib aktif di semua tabel user |
| Deploy | Vercel dan/atau Cloudflare | Dipilih per produk berdasarkan kebutuhan edge/storage |
| Email transaksional | Resend (rencana) | Hanya setelah domain pengirim terverifikasi |

Kode integrasi Supabase sudah ada di repo ini dan siap dihubungkan nanti: `src/lib/supabase/client.ts` (browser client, anon key, aman mode demo tanpa env), `src/lib/supabase/server.ts` (server client, service role hanya di server), `src/lib/env.ts` (validasi env: demo vs production), dan `supabase/migrations/0001_init.sql` (tabel inti produk ini + `owner_id` + RLS default-deny + policy owner-only). Langkah menghubungkan project ada di [docs/SUPABASE.md](docs/SUPABASE.md). **Belum ada project Supabase live yang terhubung ke repo ini.**

Prinsip: rahasia hanya lewat environment variables (lihat `.env.example`, tanpa nilai), tidak ada secret di repo, dan setiap tabel Supabase yang menyimpan data user wajib RLS sebelum dipakai produksi.

## Brand

| Elemen | Detail |
|---|---|
| Nama | JalurIzin UMKM (working title — menunggu cek brand/trademark final sebelum peluncuran komersial) |
| Tagline | Urutan izin usaha, jelas langkah demi langkah. |
| Logo | `assets/logo.svg` — mark geometris original + wordmark, terbaca di ukuran kecil |
| Warna utama | `#1E3A8A` |
| Warna aksen | `#EAB308` |
| Warna latar lembut | `#EFF6FF` |
| Tipografi | Headline: Plus Jakarta Sans tebal. Body: Inter. Angka biaya dan langkah memakai tabular nums. |
| Voice/tone | Tenang, presisi, tanpa menakut-nakuti. Setiap klaim regulasi wajib bersumber resmi dan bertanggal. |

## Founder

Dibangun oleh **Abdulloh Hafidz** (Hafidz Dev) — full-stack developer & SEO dari Indonesia.
Portfolio: [abdullohhafidz.web.id](https://abdullohhafidz.web.id)

Produk ini bagian dari portofolio 10 produk yang dibangun bertahap dengan prinsip:
produk benar-benar dipakai user nyata dulu, baru fitur dan credit menyusul.
Angka user/penjualan hanya dilaporkan apa adanya — nol disebut nol.

## Lisensi

All rights reserved — prototype, not open source. Kode dan brand di repo ini milik Abdulloh Hafidz; repo publik untuk transparansi build-in-public, bukan lisensi penggunaan.
