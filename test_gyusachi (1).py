"""Bộ kiểm thử tự động GYUSACHI - mỗi hàm test_TC_xx ứng với một ca trong Phụ lục D của báo cáo.

Chạy:  pytest tests -v          (cần PostgreSQL đã nạp SQL/01..23 và biến môi trường DB_PASSWORD)
CẢNH BÁO: các test ghi/xoá đơn hàng -> CHỈ chạy trên cơ sở dữ liệu thử, không chạy trên dữ liệu thật.
"""
import os, sys
from datetime import datetime

os.environ.setdefault("SECRET_KEY", "test-secret-key-only-for-pytest")
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

import pytest
import app as A
from db import query, execute

# --- PIN trong dữ liệu mẫu (SQL/02, SQL/23) ---
PV_ID, PV_PIN = "04", "4444"          # nhân viên phục vụ
MGR_PIN, OWNER_PIN = "1111", "1357"   # Quản lí, Chủ
PKG_299, PKG_199 = 3, 1


# ============ tiện ích ============
@pytest.fixture(autouse=True)
def clean():
    def wipe():
        for t in ("order_payments", "service_calls", "order_items", "orders"):
            execute(f"DELETE FROM {t}")
        execute("UPDATE dining_tables SET status='AVAILABLE'")
        A._FAILS.clear()
        A._SETTINGS_CACHE.update(at=0.0, val=None)
    wipe(); yield; wipe()


def client():
    A.app.config["TESTING"] = True
    return A.app.test_client()


def staff_client():
    c = client()
    assert c.post("/api/verify-pin", json={"id": PV_ID, "pin": PV_PIN}).get_json()["success"]
    return c


def cashier_client():
    c = client()
    assert c.post("/api/cashier/login", json={"staff_id": PV_ID, "pin": PV_PIN}).get_json()["success"]
    return c


def mgr_client(pin):
    c = client()
    assert c.post("/api/manager/login", json={"pin": pin}).get_json()["success"]
    return c


def open_table(table="B3", guests=4, pkg=PKG_299, drink=None):
    r = staff_client().post("/api/orders/open", json={"table_id": table, "staff_id": PV_ID, "guests": guests,
                                                        "package_id": pkg, "drink_package_id": drink})
    j = r.get_json(); assert j["success"], j
    return j["order"]["id"]


def qr(table):  # header của khách quét QR
    return {"X-Table-Key": A.qr_token(table)}


def send(table, order_id, items, key=None, as_staff=False):
    c = staff_client() if as_staff else client()
    body = {"items": items}
    if not as_staff: body["source"] = "QR"
    return c.post(f"/api/orders/{order_id}/items", json=body, headers=qr(table) if key is None else key)


def one(sql, p=None): return query(sql, p, one=True)


def backdate_order(order_id, when):
    execute("UPDATE orders SET created_at=%s WHERE id=%s", (when, order_id))


def bill_order(**kw):
    o = dict(package_name="Buffet 299K", package_price=299000, drink_name=None, drink_price=0,
             guests=4, created_at=datetime(2026, 11, 25, 12, 0))     # thứ 4, buổi trưa
    o.update(kw); return o


# ============ KH - khách quét QR ============
def test_TC_01_qr_ban_da_mo():
    open_table("B3")
    r = client().get("/ban/B3", query_string={"k": A.qr_token("B3")})
    assert r.status_code == 200

def test_TC_02_qr_sai_khoa_bi_chan():
    r = client().get("/ban/A1", query_string={"k": "sai"})
    assert r.status_code == 403

def test_TC_03_sua_tham_so_k():
    oid = open_table("B3"); bad = A.qr_token("B3")[:-1] + ("0" if A.qr_token("B3")[-1] != "0" else "1")
    r = send("B3", oid, [{"type": "PACKAGE", "id": 17, "qty": 1}], key={"X-Table-Key": bad}).get_json()
    assert not r["success"]
    assert one("SELECT COUNT(*) n FROM order_items WHERE order_id=%s", (oid,))["n"] == 0

def test_TC_04_khoa_ban_khac():
    open_table("B3"); oid2 = open_table("A2")
    r = send("A2", oid2, [{"type": "PACKAGE", "id": 17, "qty": 1}], key=qr("B3")).get_json()
    assert not r["success"]

def test_TC_05_gui_mon_buffet_hop_le():
    oid = open_table("B3")
    assert send("B3", oid, [{"type": "PACKAGE", "id": 17, "qty": 2}]).get_json()["success"]
    row = one("SELECT status, source, station_id, qty FROM order_items WHERE order_id=%s", (oid,))
    assert (row["status"], row["source"], row["station_id"], row["qty"]) == ("NEW", "QR", "ST03", 2)

def test_TC_06_khach_goi_mon_le_ngoai_quay_pha_che():
    oid = open_table("B3")
    r = send("B3", oid, [{"type": "ALACARTE", "id": 1, "qty": 1}]).get_json()   # món ST04
    assert not r["success"] and "Gọi nhân viên" in r["message"]

@pytest.mark.parametrize("qty", [0, 100])
def test_TC_07_so_luong_ngoai_khoang(qty):
    oid = open_table("B3")
    assert not send("B3", oid, [{"type": "PACKAGE", "id": 17, "qty": qty}]).get_json()["success"]

def test_TC_08_khach_goi_sau_120_phut():
    oid = open_table("B3")
    assert send("B3", oid, [{"type": "PACKAGE", "id": 17, "qty": 1}]).get_json()["success"]
    execute("UPDATE order_items SET created_at = NOW() - INTERVAL '130 minutes' WHERE order_id=%s", (oid,))
    assert not send("B3", oid, [{"type": "PACKAGE", "id": 17, "qty": 1}]).get_json()["success"]
    assert send("B3", oid, [{"type": "PACKAGE", "id": 52, "qty": 1}]).get_json()["success"]   # tráng miệng

def test_TC_09_nhan_vien_goi_sau_120_phut():
    oid = open_table("B3")
    send("B3", oid, [{"type": "PACKAGE", "id": 17, "qty": 1}])
    execute("UPDATE order_items SET created_at = NOW() - INTERVAL '130 minutes' WHERE order_id=%s", (oid,))
    assert send("B3", oid, [{"type": "PACKAGE", "id": 17, "qty": 1}], as_staff=True).get_json()["success"]

def test_TC_10_mot_mon_sai_trong_gio_khong_ghi_mon_nao():
    oid = open_table("B3", pkg=PKG_199)
    items = [{"type": "PACKAGE", "id": 16, "qty": 1}, {"type": "PACKAGE", "id": 17, "qty": 1}, {"type": "PACKAGE", "id": 53, "qty": 1}]
    r = send("B3", oid, items).get_json()
    assert not r["success"]
    assert one("SELECT COUNT(*) n FROM order_items WHERE order_id=%s", (oid,))["n"] == 0

# ============ PV - phục vụ ============
def test_TC_11_mo_ban_da_co_khach():
    open_table("B2")
    r = staff_client().post("/api/orders/open", json={"table_id": "B2", "staff_id": PV_ID, "guests": 2, "package_id": PKG_299})
    assert not r.get_json()["success"]

@pytest.mark.parametrize("g", [0, 61])
def test_TC_12_so_khach_ngoai_khoang(g):
    r = staff_client().post("/api/orders/open", json={"table_id": "B4", "staff_id": PV_ID, "guests": g, "package_id": PKG_299})
    assert not r.get_json()["success"]

def test_TC_13_goi_nuoc_khong_ap_dung_hom_nay(monkeypatch):
    monkeypatch.setattr(A, "vn_now", lambda: datetime(2026, 11, 27, 12, 0))   # thứ 6
    r = staff_client().post("/api/orders/open", json={"table_id": "B5", "staff_id": PV_ID, "guests": 2,
                                                        "package_id": PKG_299, "drink_package_id": 7})
    assert not r.get_json()["success"]

# ============ BEP ============
def _item_new(table="B3", station="ST03", mid=17):
    oid = open_table(table); send(table, oid, [{"type": "PACKAGE", "id": mid, "qty": 1}])
    return oid, one("SELECT id FROM order_items WHERE order_id=%s", (oid,))["id"]

def _kitchen(station="ST03"):
    c = client(); station_pin = one("SELECT pin FROM stations WHERE id=%s", (station,))["pin"]
    assert c.post("/api/verify-pin", json={"id": station, "pin": station_pin}).get_json()["success"]
    return c

def test_TC_14_bep_nhan_mon():
    _, iid = _item_new(); c = _kitchen()
    assert c.post(f"/api/kitchen/item/{iid}/status", json={"status": "DOING", "station_id": "ST03"}).get_json()["success"]
    assert one("SELECT status FROM order_items WHERE id=%s", (iid,))["status"] == "DOING"

def test_TC_15_nhay_coc_trang_thai():
    _, iid = _item_new(); c = _kitchen()
    assert c.post(f"/api/kitchen/item/{iid}/status", json={"status": "DONE", "station_id": "ST03"}).status_code == 409

def test_TC_16_hai_may_cung_bam():
    _, iid = _item_new(); c1, c2 = _kitchen(), _kitchen()
    assert c1.post(f"/api/kitchen/item/{iid}/status", json={"status": "DOING", "station_id": "ST03"}).status_code == 200
    assert c2.post(f"/api/kitchen/item/{iid}/status", json={"status": "DOING", "station_id": "ST03"}).status_code == 409

# ============ huỷ món ============
def test_TC_17_huy_mon_new():
    oid, iid = _item_new()
    r = client().post(f"/api/order-items/{iid}/cancel", json={"source": "QR"}, headers=qr("B3")).get_json()
    assert r["success"] and one("SELECT status FROM order_items WHERE id=%s", (iid,))["status"] == "CANCELLED"

def test_TC_18_huy_mon_da_doing():
    _, iid = _item_new(); _kitchen().post(f"/api/kitchen/item/{iid}/status", json={"status": "DOING", "station_id": "ST03"})
    assert not client().post(f"/api/order-items/{iid}/cancel", json={"source": "QR"}, headers=qr("B3")).get_json()["success"]

def test_TC_19_huy_combo():
    combo = one("SELECT a.id FROM alacarte_items a JOIN combo_details c ON c.combo_id=a.id WHERE a.is_active AND "
                "a.station_code='ST01' AND NOT EXISTS (SELECT 1 FROM combo_details d WHERE d.combo_id=a.id AND d.station_code<>'ST01') LIMIT 1")
    if not combo: pytest.skip("Dữ liệu mẫu không có combo chỉ gồm quầy pha chế để khách tự gọi")
    oid = open_table("B3"); choices = {}
    for p in query("SELECT id, choices FROM combo_details WHERE combo_id=%s AND choices IS NOT NULL", (combo["id"],)):
        choices[str(p["id"])] = p["choices"].split("|")[0]
    assert send("B3", oid, [{"type": "ALACARTE", "id": combo["id"], "qty": 1, "choices": choices}]).get_json()["success"]
    pid = one("SELECT id FROM order_items WHERE order_id=%s AND kind='COMBO'", (oid,))["id"]
    assert client().post(f"/api/order-items/{pid}/cancel", json={"source": "QR"}, headers=qr("B3")).get_json()["success"]
    assert one("SELECT COUNT(*) n FROM order_items WHERE order_id=%s AND status<>'CANCELLED'", (oid,))["n"] == 0

# ============ gọi nhân viên ============
def test_TC_20_21_goi_nhan_vien_va_gui_lap():
    open_table("B3"); c = client()
    assert c.post("/api/service-call", json={"table_id": "B3", "kind": "CALL"}, headers=qr("B3")).get_json()["success"]
    c.post("/api/service-call", json={"table_id": "B3", "kind": "CALL"}, headers=qr("B3"))
    assert one("SELECT COUNT(*) n FROM service_calls WHERE table_id='B3' AND kind='CALL' AND status='OPEN'")["n"] == 1

def test_TC_22_bill_khi_chua_co_don():
    r = client().post("/api/service-call", json={"table_id": "A1", "kind": "BILL"}, headers=qr("A1")).get_json()
    assert not r["success"]

def test_TC_23_xac_nhan_yeu_cau():
    open_table("B3"); client().post("/api/service-call", json={"table_id": "B3", "kind": "CALL"}, headers=qr("B3"))
    cid = one("SELECT id FROM service_calls")["id"]
    assert staff_client().post(f"/api/service-calls/{cid}/done").get_json()["success"]
    row = one("SELECT status, done_by FROM service_calls WHERE id=%s", (cid,))
    assert row["status"] == "DONE" and row["done_by"]

# ============ TN - tính tiền ============
def test_TC_24_hoa_don_mau_968760():
    b = A.compute_bill(bill_order(), [], guests=4)
    assert (b["promo_free"], b["discount"], b["total"]) == (1, 299000, 968760)

def test_TC_25_ngay_le_khong_uu_dai():
    b = A.compute_bill(bill_order(created_at=datetime(2026, 12, 25, 12, 0)), [], guests=4)
    assert b["promo_free"] == 0 and b["total"] == round(299000 * 4 * 1.08)

def test_TC_26_the_tich_diem_cung_uu_dai_nhom():
    b = A.compute_bill(bill_order(), [], guests=4, promo=True, voucher="P5")
    assert b["voucher_error"]

def test_TC_tinh_tien_ngoai_gio_toi_t6_khong_uu_dai():
    b = A.compute_bill(bill_order(created_at=datetime(2026, 11, 27, 19, 0)), [], guests=4)   # tối thứ 6
    assert b["promo_free"] == 0

def _order_with_bill(table="B3", guests=2, pkg=PKG_199):
    oid = open_table(table, guests, pkg)
    backdate_order(oid, datetime(2026, 11, 25, 12, 0))
    return oid

def test_TC_27_tong_khoan_thu_lech():
    oid = _order_with_bill()
    r = cashier_client().post(f"/api/cashier/pay/{oid}", json={"promo": "off", "payments": [{"method": "CASH", "amount": 1000}]}).get_json()
    assert not r["success"] and one("SELECT status FROM orders WHERE id=%s", (oid,))["status"] == "OPEN"

def test_TC_28_nhieu_hinh_thuc():
    oid = _order_with_bill(); total = round(199000 * 2 * 1.08)
    r = cashier_client().post(f"/api/cashier/pay/{oid}", json={"promo": "off", "payments": [
        {"method": "CASH", "amount": 200000}, {"method": "TRANSFER", "amount": total - 200000}]}).get_json()
    assert r["success"] and r["total"] == total
    assert one("SELECT status FROM orders WHERE id=%s", (oid,))["status"] == "CLOSED"
    assert one("SELECT COUNT(*) n FROM order_payments WHERE order_id=%s", (oid,))["n"] == 2

def test_TC_29_con_mon_bep_chua_xong():
    oid = _order_with_bill(); send("B3", oid, [{"type": "PACKAGE", "id": 17, "qty": 1}])
    c = cashier_client(); body = {"promo": "off", "payments": [{"method": "CASH"}]}
    r1 = c.post(f"/api/cashier/pay/{oid}", json=body); assert r1.status_code == 409 and r1.get_json()["pending"]
    assert c.post(f"/api/cashier/pay/{oid}", json={**body, "force": True}).get_json()["success"]

def test_TC_30_thanh_toan_lai():
    oid = _order_with_bill(); c = cashier_client(); body = {"promo": "off", "payments": [{"method": "CASH"}]}
    assert c.post(f"/api/cashier/pay/{oid}", json=body).get_json()["success"]
    assert not c.post(f"/api/cashier/pay/{oid}", json=body).get_json()["success"]

# ============ chuyển / gộp / đổi vé ============
def test_TC_31_chuyen_ban():
    oid = open_table("B3")
    assert staff_client().post(f"/api/orders/{oid}/move", json={"to_table_id": "B6"}).get_json()["success"]
    assert one("SELECT status FROM dining_tables WHERE id='B3'")["status"] == "AVAILABLE"
    assert one("SELECT status FROM dining_tables WHERE id='B6'")["status"] == "OCCUPIED"

def test_TC_32_gop_ban_khac_ve():
    a = open_table("B3", pkg=PKG_299); open_table("B4", pkg=PKG_199)
    assert not staff_client().post(f"/api/orders/{a}/merge", json={"from_table_id": "B4"}).get_json()["success"]

def test_TC_33_doi_ve_co_mon_khong_thuoc_goi_moi():
    oid = open_table("B3", pkg=6)      # 469K
    top = one("SELECT m.id FROM menu_items m JOIN package_items pi ON pi.menu_item_id=m.id WHERE pi.package_id=6 AND m.is_active "
              "AND NOT EXISTS (SELECT 1 FROM package_items p2 WHERE p2.menu_item_id=m.id AND p2.package_id=1) LIMIT 1")
    send("B3", oid, [{"type": "PACKAGE", "id": top["id"], "qty": 1}], as_staff=True)
    assert not staff_client().post(f"/api/orders/{oid}/change-package", json={"package_id": PKG_199}).get_json()["success"]

# ============ XT - xác thực & phân quyền ============
def test_TC_34_sai_pin_5_lan_bi_khoa():
    c = client()
    for _ in range(5): c.post("/api/verify-pin", json={"id": PV_ID, "pin": "0000"})
    r = c.post("/api/verify-pin", json={"id": PV_ID, "pin": PV_PIN})
    assert r.status_code == 429

def test_TC_35_quan_ly_khong_xem_bao_cao():
    assert mgr_client(MGR_PIN).get("/api/manager/report").status_code == 403

def test_TC_36_chu_xem_kho():
    assert mgr_client(OWNER_PIN).get("/api/manager/pv").status_code == 200

def test_TC_khach_khong_vao_trang_quan_ly():
    assert client().get("/api/manager/overview").status_code in (401, 403)

# ============ CHU ============
def _paid_invoice():
    oid = _order_with_bill(); cashier_client().post(f"/api/cashier/pay/{oid}", json={"promo": "off", "payments": [{"method": "CASH"}]}); return oid

def test_TC_37_huy_hoa_don_thieu_ly_do():
    oid = _paid_invoice()
    assert not mgr_client(OWNER_PIN).post(f"/api/manager/invoice/{oid}/void", json={"reason": "ab"}).get_json()["success"]

def test_TC_38_huy_hoa_don_hop_le():
    oid = _paid_invoice()
    assert mgr_client(OWNER_PIN).post(f"/api/manager/invoice/{oid}/void", json={"reason": "Nhập nhầm số khách"}).get_json()["success"]
    assert one("SELECT voided_at FROM orders WHERE id=%s", (oid,))["voided_at"] is not None
    assert one("SELECT COUNT(*) n FROM audit_log WHERE action ILIKE '%%hoá đơn%%'")["n"] >= 1

def test_TC_39_vat_ngoai_khoang():
    r = mgr_client(OWNER_PIN).post("/api/manager/settings", json={"vat_percent": 31, "lunch_end_hour": 15, "group_size": 4, "dinner_days": [0, 1, 2, 3]}).get_json()
    assert not r["success"]

# ============ ADM ============
def test_TC_44_dat_lai_pin_trung():
    adm = client(); assert adm.post("/api/manager/login", json={"pin": "2468"}).get_json()["success"]
    r = adm.post("/api/manager/system/reset-pin", json={"kind": "staff", "id": "05", "pin": PV_PIN}).get_json()   # trùng PIN của 04
    assert not r["success"]
