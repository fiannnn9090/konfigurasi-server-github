# Runbook server-a11202214514 (Ubuntu 26.04 LTS)

Konfigurasi server tugas Sistem Operasi, Universitas Dian Nuswantoro.
Seluruh kredensial disamarkan.

## Arsitektur
```mermaid
flowchart LR
  H[Mac host] -- Host-Only --> V[VM 192.168.45.14]
  V --> DNS[BIND9 :53]
  V --> SSH[OpenSSH :22]
  V --> FTP[vsftpd :21, 40000-40100]
  V --> MAIL[Postfix :25 / Dovecot :110, :143]
  V --> NG[Nginx :80]
  NG --> APP[nim.local]
  NG --> ADM[admin.nim.local]
  NG --> WM[webmail.nim.local - Roundcube]
  APP --> PHP[PHP-FPM 8.5]
  ADM --> PHP
  WM --> PHP
  PHP --> DB[(MySQL)]
  WM --> MAIL
```

## Layanan dan lokasi konfigurasi
| Layanan | Service | Konfigurasi |
|---|---|---|
| Web | nginx, php8.5-fpm | /etc/nginx/sites-enabled/ |
| DNS | named | /etc/bind/ |
| Database | mysql | /etc/mysql/ |
| FTP | vsftpd | /etc/vsftpd.conf |
| Mail | postfix, dovecot | /etc/postfix/, /etc/dovecot/ |
| Webmail | nginx | /etc/roundcube/ |
| Keamanan | ssh, fail2ban, ufw | /etc/ssh/, /etc/fail2ban/, /etc/ufw/ |

## Cek status
    systemctl status nginx php8.5-fpm named mysql vsftpd postfix dovecot fail2ban ssh
    sudo ufw status verbose
    sudo fail2ban-client status sshd

## Backup
Cron setiap 02:00 menjalankan /home/fian/backup-db.sh.
Hasil di /var/backups/mysql, file .sql lebih lama dari 7 hari dihapus.

## Restore
    sudo mysql app_pendaftaran < /var/backups/mysql/NAMA_FILE.sql
