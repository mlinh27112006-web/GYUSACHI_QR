"""45 ca kiểm thử tự động theo mã nguồn GYUSACHI (không cần PostgreSQL).
Chạy: pytest tests/test_45_cases.py -v
Lưu ý: kiểm thử hàm nghiệp vụ thuần, xác thực, kho, khuyến mãi; không phải 45 luồng DB end-to-end.
"""
from datetime import datetime
import pytest
from flask import session
from app import app
from core.helpers import OrderError, group_by_category, clean_name, vnd, parse_days, num, parse_day
from core.auth import pin_hash, pin_check, qr_token, qr_ok
from controllers.staff_controller import is_customer_request
from models.inventory_model import pv_row, pv_auto_fields
from models import billing_model as billing

@pytest.mark.parametrize("value,expected", [
(" Bò   Mỹ ","Bò Mỹ"),("Sushi cá hồi","Sushi cá hồi"),("  Nước suối  ","Nước suối"),("Món\tA","Món A"),("Combo   buffet  ","Combo buffet")])
def test_TC_clean_name_valid(value,expected): assert clean_name(value,50)==expected

@pytest.mark.parametrize("value,limit",[("",50),("   ",50),("A"*51,50)])
def test_TC_clean_name_invalid(value,limit):
    with pytest.raises(OrderError): clean_name(value,limit)

@pytest.mark.parametrize("value,expected",[("1",1.0),("1,25",1.25),(0,0.0),("250.50",250.5),(" 9 ",9.0)])
def test_TC_num_valid(value,expected): assert num(value,"Số lượng")==expected

@pytest.mark.parametrize("value",["abc","-1","nan","10000001"])
def test_TC_num_invalid(value):
    with pytest.raises(OrderError): num(value,"Số lượng")

@pytest.mark.parametrize("raw,expected",[("1,2,3",[1,2,3]),("0,1,8,7",[1,7]),("abc,2,,5",[2,5])])
def test_TC_parse_days(raw,expected): assert parse_days(raw)==expected

def test_TC_parse_day_valid(): assert parse_day("2026-11-26").isoformat()=="2026-11-26"
def test_TC_parse_day_invalid():
    with pytest.raises(OrderError): parse_day("26/11/2026")

@pytest.mark.parametrize("value,expected",[(0,"0đ"),(150000,"150.000đ"),(1234567,"1.234.567đ")])
def test_TC_vnd_format(value,expected): assert vnd(value)==expected

def test_TC_group_category_respects_menu_order():
    got=group_by_category([{"category":"Sushi","id":1},{"category":"Khai vị","id":2},{"category":"Salad","id":3}])
    assert [x["name"] for x in got]==["Khai vị","Salad","Sushi"]

def test_TC_group_category_keeps_all_items():
    got=group_by_category([{"category":"Sushi","id":1},{"category":"Sushi","id":2}])
    assert len(got)==1 and len(got[0]["items"])==2

def test_TC_pin_hash_not_plaintext():
    h=pin_hash("1234"); assert h!="1234" and h.startswith("pbkdf2:")
def test_TC_pin_hash_validates_correct_pin(): assert pin_check(pin_hash("2468"),"2468") is True
def test_TC_pin_hash_rejects_wrong_pin(): assert pin_check(pin_hash("2468"),"0000") is False
def test_TC_legacy_pin_valid(): assert pin_check("1234","1234") is True
def test_TC_legacy_pin_wrong(): assert pin_check("1234","9999") is False
def test_TC_empty_pin_rejected(): assert pin_check("","1234") is False

def test_TC_qr_token_stable_same_table():
    with app.app_context(): assert qr_token("B1")==qr_token("b1")
def test_TC_qr_token_different_tables():
    with app.app_context(): assert qr_token("B1")!=qr_token("B2")
def test_TC_qr_ok_rejects_wrong_token():
    with app.app_context(): assert qr_ok("B1","wrong") is False

def test_TC_qr_source_is_customer():
    with app.test_request_context("/"): assert is_customer_request({"source":"QR"}) is True
def test_TC_anonymous_request_is_customer():
    with app.test_request_context("/"): assert is_customer_request({}) is True
def test_TC_logged_staff_is_not_customer():
    with app.test_request_context("/"):
        session["staff"]=10
        assert is_customer_request({}) is False

def test_TC_inventory_out_of_stock():
    r=pv_row({"so_luong":0,"ton_toi_thieu":5,"dinh_muc":1})
    assert r["out"] is True and r["low"] is False
def test_TC_inventory_low_stock():
    r=pv_row({"so_luong":3,"ton_toi_thieu":5,"dinh_muc":1})
    assert r["low"] is True and r["out"] is False
def test_TC_inventory_manual_update(): assert pv_auto_fields({"ma_update":2})==(2,None,0)
def test_TC_inventory_auto_requires_positive_norm():
    with pytest.raises(OrderError): pv_auto_fields({"ma_update":1,"kieu_tru":"KHACH","dinh_muc":0})
def test_TC_inventory_auto_accepts_customer_norm():
    assert pv_auto_fields({"ma_update":1,"kieu_tru":"KHACH","dinh_muc":"0,5"})==(1,"KHACH",0.5)

def test_TC_buffet_promo_excludes_holiday(monkeypatch):
    fake={"group_size":4,"lunch_end_hour":15,"dinner_days":[0,1,2,3]}
    monkeypatch.setattr(billing,"get_settings",lambda *a,**k:fake)
    monkeypatch.setattr(billing,"is_holiday",lambda d:True)
    ok,_=billing.promo_auto(datetime(2026,12,8,12,0))
    assert ok is False
