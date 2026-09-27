# Konfigurasi Server - Tugas Sistem Operasi

Repository ini berisi file konfigurasi utama dari server Ubuntu yang dibangun untuk
tugas UTS & UAS mata kuliah Sistem Operasi - Universitas Dian Nuswantoro.

## Struktur
- `nginx/` - Virtual host untuk nim.local, admin.nim.local, webmail.nim.local
- `postfix/` - Konfigurasi mail transfer agent (SMTP)
- `dovecot/` - Konfigurasi IMAP/POP3 server
- `bind9/` - Konfigurasi DNS server & zone file domain nim.local
- `mysql/` - Konfigurasi MySQL server
- `vsftpd/` - Konfigurasi FTP server dengan chroot jail
- `ssh/` - Konfigurasi SSH (key-only authentication)
- `ufw-fail2ban/` - Aturan firewall & anti brute-force
- `app-php/` - Contoh koneksi database aplikasi (password di-redact)

## Catatan
Seluruh kredensial (password) telah disamarkan sebelum file di-commit.

## Layanan yang Dibangun
- DNS Server (BIND9) - domain nim.local
- Database Server (MySQL)
- Web Server (Nginx + PHP-FPM)
- FTP Server (vsftpd)
- Mail & Webmail Server (Postfix + Dovecot + Roundcube)
- Hardening: UFW, Fail2ban, SSH key-only
