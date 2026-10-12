# n8n Workflow Automation

## Khởi động

Tạo thư mục lưu dữ liệu và cấp quyền cho user `node` trong container:

```bash
cd /home/namtp/docker-services
mkdir -p data/n8n
sudo chown -R 1000:1000 data/n8n
```

Khởi động riêng n8n:

```bash
cd /home/namtp/docker-services/services/n8n
docker compose up -d
docker compose ps
```

Truy cập giao diện tại http://localhost:5678 và tạo tài khoản owner ở lần đăng nhập đầu tiên.

## Cấu hình

- Image: `docker.n8n.io/n8nio/n8n:latest`
- Port: `5678`
- Timezone: `Asia/Ho_Chi_Minh`
- Data: `../../data/n8n` -> `/home/node/.n8n`
- Network: `n8n-network`
- Database mặc định: SQLite, nằm trong thư mục data persistent ở trên

## Quản lý

```bash
# Xem log
docker compose logs -f n8n

# Restart
docker compose restart n8n

# Dừng và xóa container/network; dữ liệu vẫn được giữ lại
docker compose down

# Cập nhật image
docker compose pull
docker compose up -d
```

## Webhook và domain public

Cấu hình hiện tại dành cho máy local. Nếu chạy qua domain/reverse proxy, thay các biến sau trong `docker-compose.yml`:

```yaml
N8N_HOST: n8n.example.com
N8N_PROTOCOL: https
N8N_WEBHOOK_URL: https://n8n.example.com/
```

Sau đó restart n8n:

```bash
docker compose up -d
```
