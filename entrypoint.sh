#!/bin/bash
set -e

FTP_USER=${FTP_USER:-alumno}
FTP_PASS=${FTP_PASS:-alumno123}
FTP_HOME=${FTP_HOME:-/home/vsftpd}

# Si el usuario no existe, lo crea. Si existe, actualiza su pass.
if ! id "$FTP_USER" >/dev/null 2>&1; then
  useradd -m -d "$FTP_HOME" -s /bin/false "$FTP_USER"
fi
echo "$FTP_USER:$FTP_PASS" | chpasswd

mkdir -p "$FTP_HOME"
chown -R "$FTP_USER:$FTP_USER" "$FTP_HOME"

exec /usr/sbin/vsftpd /etc/vsftpd.conf
