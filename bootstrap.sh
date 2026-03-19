#!/bin/bash
exec > >(tee -a /var/log/user-data.log | logger -t user-data -s 2>/dev/console) 2>&1

echo "[ІНФО] Початок виконання - $(date)"

if ! command -v apache2 &> /dev/null; then
  apt-get update -y && apt-get install -y apache2
fi

sed -i "s/Listen 80/Listen ${WEB_PORT}/" /etc/apache2/ports.conf

mkdir -p ${DOC_ROOT}
cat <<HTML > ${DOC_ROOT}/index.html
<!DOCTYPE html>
<html>
<head>
  <title>Лабораторна робота №3 - IaC Terraform</title>
  <style>
    body { font-family: sans-serif; background-color: #e9ecef; text-align: center; padding-top: 10vh; }
    .container { background: white; padding: 40px; border-radius: 12px; box-shadow: 0 10px 20px rgba(0,0,0,0.1); display: inline-block; max-width: 600px; }
    h1 { color: #5c6bc0; }
    p { text-align: left; border-bottom: 1px solid #f1f3f5; padding-bottom: 5px; }
  </style>
</head>
<body>
  <div class="container">
    <h1>AWS Інфраструктура успішно розгорнута</h1>
    <p><strong>Студент:</strong> ${STUDENT}</p>
    <p><strong>Server Name:</strong> ${SERVER_NAME}</p>
    <p><strong>Document Root:</strong> ${DOC_ROOT}</p>
    <p><strong>Порт:</strong> ${WEB_PORT}</p>
    <p><strong>Час:</strong> $(date)</p>
  </div>
</body>
</html>
HTML

chown -R www-data:www-data ${DOC_ROOT}
chmod -R 755 ${DOC_ROOT}

cat <<VHOST > /etc/apache2/sites-available/custom-site.conf
<VirtualHost *:${WEB_PORT}>
  ServerName ${SERVER_NAME}
  DocumentRoot ${DOC_ROOT}
  ErrorLog \/var/log/apache2/custom_error.log
  CustomLog \/var/log/apache2/custom_access.log combined
</VirtualHost>
VHOST

if ! grep -q "<Directory ${DOC_ROOT}>" /etc/apache2/apache2.conf; then
  cat <<DIR >> /etc/apache2/apache2.conf
<Directory ${DOC_ROOT}>
  Options Indexes FollowSymLinks
  AllowOverride None
  Require all granted
</Directory>
DIR
fi

a2dissite 000-default.conf
a2ensite custom-site.conf
systemctl restart apache2 && systemctl enable apache2

echo "[ІНФО] Завершено успішно - $(date)"
