#!/bin/bash
cat > /etc/systemd/system/myapp.service <<'INNER'
[Unit]
Description=My Python Flask App
After=network.target

[Service]
User=root
WorkingDirectory=/home/ec2-user/myapp
ExecStart=/usr/local/bin/gunicorn --workers 2 --bind 0.0.0.0:80 app:app
Restart=always

[Install]
WantedBy=multi-user.target
INNER

systemctl daemon-reload
systemctl enable myapp
systemctl restart myapp
