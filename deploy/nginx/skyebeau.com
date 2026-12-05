server {
    listen 443 ssl;
    server_name skyebeau.com;

    ssl_certificate /etc/letsencrypt/live/skyebeau.com/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/skyebeau.com/privkey.pem;
    include /etc/letsencrypt/options-ssl-nginx.conf;
    ssl_dhparam /etc/letsencrypt/ssl-dhparams.pem;

    root /var/www;
    index index.html;

    location = /crypto-charts {
        return 301 /crypto-charts/;
    }

    location /crypto-charts/api/ {
        proxy_pass http://127.0.0.1:9000/;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }

    location /crypto-charts/ {
        try_files $uri $uri/ /crypto-charts/index.html;
    }

    location = /ai-document-platform {
        return 301 /ai-document-platform/;
    }

    location /ai-document-platform/ {
        try_files $uri $uri/ /ai-document-platform/index.html;
    }

    location = /api/documents { return 301 /api/documents/; }

    location /api/ {
        proxy_pass http://127.0.0.1:8000/;
        proxy_http_version 1.1;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }

    location /polls/ {
        proxy_pass http://127.0.0.1:8001;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }

    location = /crypto-realtime {
        return 301 /crypto-realtime/;
    }

    location /crypto-realtime/ {
        proxy_pass http://127.0.0.1:4000/;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_read_timeout 3600s;
    }

    location / {
        root /var/www/portfolio;
        try_files $uri $uri/ =404;
    }
}

server {
    listen 80;
    server_name skyebeau.com;
    return 301 https://$host$request_uri;
}
