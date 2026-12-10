# syntax=docker/dockerfile:1
FROM openresty/openresty:alpine

# 站台設定：取代映像內建的 default.conf，根目錄指到 /var/www/html
COPY <<'EOF' /etc/nginx/conf.d/default.conf
types {
    application/manifest+json webmanifest;
}

server {
    listen 80;
    server_name _;

    # 前面由 Caddy 反向代理（負責 HTTPS）：
    # 取得真實訪客 IP，並讓轉址用相對路徑，不會跳到 http://容器內部:80
    set_real_ip_from 127.0.0.1;
    set_real_ip_from 172.16.0.0/12;
    set_real_ip_from 10.0.0.0/8;
    real_ip_header   X-Forwarded-For;
    real_ip_recursive on;
    absolute_redirect off;

    root  /var/www/html;
    index index.html;

    location / {
        try_files $uri $uri/ /index.html;
    }

    # Service worker 與 manifest 不快取，App 更新時才能馬上拿到新版
    location = /sw.js {
        add_header Cache-Control "no-cache";
    }
    location = /manifest.webmanifest {
        add_header Cache-Control "no-cache";
    }
}
EOF

COPY src/ /var/www/html/
RUN rm -f /var/www/html/README.txt

EXPOSE 80
