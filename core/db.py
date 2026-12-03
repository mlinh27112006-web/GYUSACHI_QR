"""Người phụ trách: Mai Linh
Mô tả: Kết nối PostgreSQL dùng Connection Pool để tái sử dụng kết nối nhanh trên Render + Neon.
"""
import threading
import time
from contextlib import contextmanager

import psycopg2
import psycopg2.extras
from psycopg2.pool import ThreadedConnectionPool

from config import DATABASE_URL, DB_CONFIG, PG_OPTIONS

_POOL = None
_POOL_LOCK = threading.Lock()
_LAST_USED = {}


def _get_pool():
    global _POOL
    if _POOL is None:
        with _POOL_LOCK:
            if _POOL is None:
                if DATABASE_URL:
                    _POOL = ThreadedConnectionPool(1, 15, dsn=DATABASE_URL, options=PG_OPTIONS)
                else:
                    _POOL = ThreadedConnectionPool(1, 15, options=PG_OPTIONS, **DB_CONFIG)
    return _POOL


@contextmanager
def _borrow_conn():
    pool = _get_pool()
    conn = pool.getconn()
    cid = id(conn)
    now = time.time()
    try:
        if conn.closed:
            pool.putconn(conn, close=True)
            conn = pool.getconn()
            cid = id(conn)
        elif now - _LAST_USED.get(cid, 0) > 60:
            with conn.cursor() as c:
                c.execute("SELECT 1")
            conn.rollback()
    except Exception:
        try:
            pool.putconn(conn, close=True)
        except Exception:
            pass
        conn = pool.getconn()
        cid = id(conn)

    try:
        yield conn
        _LAST_USED[cid] = time.time()
    except Exception:
        try:
            conn.rollback()
        except Exception:
            pass
        raise
    finally:
        try:
            pool.putconn(conn, close=bool(conn.closed))
        except Exception:
            pass


def query(sql, params=None, one=False):
    """Lấy dữ liệu (SELECT). Trả về list dict, hoặc 1 dict nếu one=True."""
    with _borrow_conn() as conn:
        with conn.cursor(cursor_factory=psycopg2.extras.RealDictCursor) as cur:
            cur.execute(sql, params)
            rows = cur.fetchall()
            return (rows[0] if rows else None) if one else rows


def execute(sql, params=None):
    """Ghi dữ liệu (INSERT / UPDATE / DELETE). Nếu có RETURNING thì trả về dòng đó."""
    with _borrow_conn() as conn:
        with conn:
            with conn.cursor(cursor_factory=psycopg2.extras.RealDictCursor) as cur:
                cur.execute(sql, params)
                if cur.description:
                    return cur.fetchone()


@contextmanager
def transaction():
    """Dùng khi cần nhiều lệnh ghi LIÊN TIẾP mà phải thành công cùng nhau."""
    with _borrow_conn() as conn:
        try:
            with conn.cursor(cursor_factory=psycopg2.extras.RealDictCursor) as cur:
                yield cur
            conn.commit()
        except Exception:
            conn.rollback()
            raise
