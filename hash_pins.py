"""Người phụ trách: Mai Linh
Mô tả: Băm các PIN cũ còn lưu dạng chữ (chạy một lần).
"""
from werkzeug.security import generate_password_hash

from core.db import transaction

PREFIXES = ('pbkdf2:', 'scrypt:')

done = 0
with transaction() as cur:
    cur.execute("ALTER TABLE staffs   ALTER COLUMN pin TYPE TEXT")
    cur.execute("ALTER TABLE stations ALTER COLUMN pin TYPE TEXT")
    for table in ('staffs', 'stations'):
        cur.execute(f"SELECT id, pin FROM {table}")
        for row in cur.fetchall():
            pin = row['pin'] or ''
            if pin and not pin.startswith(PREFIXES):
                cur.execute(f"UPDATE {table} SET pin = %s WHERE id = %s",
                            (generate_password_hash(pin, method='pbkdf2:sha256:100000'), row['id']))
                done += 1
print(f"Đã băm {done} mã PIN.")
