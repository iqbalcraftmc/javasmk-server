# JavaSMK Community

Website komunitas Minecraft milik IqbalCraftMC.

## Teknologi
- Frontend: HTML, CSS, JavaScript (static)
- Hosting yang direncanakan: Cloudflare Pages
- Backend yang direncanakan: Supabase (Auth, PostgreSQL, Storage, Realtime)

## Struktur
- `index.html`: halaman utama
- `login.html`, `register.html`, `dashboard.html`: alur akun
- `forum/`: diskusi komunitas
- `chat/`: chat anggota
- `media/`: media komunitas
- `members/`: daftar dan profil anggota
- `events/`: agenda komunitas
- `information/`: pengumuman dan informasi
- `servers/`: informasi server Minecraft
- `admin/`: area pengelolaan
- `assets/`: CSS dan JavaScript
- `database/`: rancangan skema database

## Status
Kerangka frontend sedang disiapkan. Halaman yang tampil saat ini belum terhubung ke autentikasi, database, upload media, atau chat realtime.

## Identitas Minecraft
Rancangan akun Java menggunakan UUID sebagai identitas stabil dan username sebagai nama tampilan yang dapat berubah. Avatar/skin dapat diambil berdasarkan UUID. Login komunitas harus terpisah dari password Microsoft/Minecraft. Verifikasi kepemilikan akun perlu disiapkan sebelum pendaftaran publik. Dukungan identitas Bedrock/Gamertag masih perlu ditentukan.

## Retensi chat
Pesan chat dan seluruh lampirannya (gambar, video, dokumen/file) direncanakan terhapus otomatis setelah 24 jam. Konten forum, profil, pengumuman, dan events bersifat permanen. File yang sudah diunduh atau disalin penerima tidak dapat dihapus dari perangkat mereka.

## Keamanan sebelum produksi
- Aktifkan Row Level Security (RLS) pada tabel Supabase.
- Jangan pernah menaruh service-role key di frontend.
- Validasi akses admin/moderator di sisi server/database.
- Batasi ukuran dan tipe file upload.
- Implementasikan penghapusan pesan serta objek Storage lewat proses server-side terjadwal.
