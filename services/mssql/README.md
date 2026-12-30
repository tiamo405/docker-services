# SQL Server 2022 (Developer)

```bash
cd ~/docker-services/services/mssql
docker compose up -d
docker compose ps        # chờ trạng thái (healthy)
```

- Cổng: `localhost:1433`, user `sa`, mật khẩu mặc định `Sa@Passw0rd2022` (đổi bằng biến `MSSQL_SA_PASSWORD` trước khi chạy lần đầu).
- Dữ liệu: `~/docker-services/data/mssql`.
- Tạo CSDL cho dự án TKDT (chạy 1 lần):

```bash
docker exec mssql /opt/mssql-tools18/bin/sqlcmd -C -S localhost -U sa -P 'Sa@Passw0rd2022' -i /init/tctk_ql_tkdt.sql
```

- Vào sqlcmd: `docker exec -it mssql /opt/mssql-tools18/bin/sqlcmd -C -S localhost -U sa -P 'Sa@Passw0rd2022'`
- Chỉ chạy trên x86_64; cần tối thiểu 2 GB RAM.
