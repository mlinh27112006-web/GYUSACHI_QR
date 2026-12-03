# GYUSACHI – Web gọi món QR cho nhà hàng buffet

Ứng dụng Flask + PostgreSQL theo mô hình MVC. Khách quét QR ở bàn để gọi món; phục vụ, bếp, thu ngân và quản lí dùng các trang riêng.

## Nhóm thực hiện

| Người | Họ tên | MSSV | Tài khoản GitHub | Phần phụ trách |
|---|---|---|---|---|
| Nhóm trưởng | Tô Thị Mai Linh | 3120224088 | mlinh27112006-web | feature/mai-linh-core |
| Thành viên 2 | Trương Hồng Ngọc | 3120224101 | hongngoc060301-arch | feature/hong-ngoc-cashier |
| Thành viên 3 | Thái Nguyên An | 3120224001 | nguyenandn2006-bot | feature/nguyen-an-kitchen |
| Thành viên 4 | Nguyễn Thúy Hằng | 3120224046 | nguyenthuyhang240506-commits | feature/thuy-hang-staff |

## Cấu trúc

```
app.py, config.py      điểm vào, cấu hình (đọc .env)
core/                  db, helpers, auth (PIN, QR, phân quyền), audit (nhật ký), errors
models/                truy vấn CSDL và quy tắc tính toán
controllers/           8 Blueprint: auth, staff, customer, kitchen, cashier, report, menu, admin
views/                 giao diện (home, staff, customer, kitchen, cashier, manager)
```
