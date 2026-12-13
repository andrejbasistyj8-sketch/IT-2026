import sqlite3
from pathlib import Path

BASE = Path(__file__).resolve().parent
DB = BASE / 'database.db'
THRESHOLD = 8

def connect():
    conn = sqlite3.connect(DB)
    conn.execute('PRAGMA foreign_keys = ON')
    return conn

def init_db():
    with connect() as conn:
        if not conn.execute("SELECT name FROM sqlite_master WHERE type='table' AND name='departments'").fetchone():
            conn.executescript((BASE / 'schema.sql').read_text(encoding='utf-8'))
            conn.executescript((BASE / 'data.sql').read_text(encoding='utf-8'))

def search(text):
    with connect() as conn:
        return conn.execute('SELECT service_id, name, sla_hours FROM services WHERE name LIKE ? ORDER BY service_id', ('%' + text + '%',)).fetchall()

def alarm(value, threshold=THRESHOLD):
    return 'WARNING' if value > threshold else 'OK'

def event_rows():
    with connect() as conn:
        rows = conn.execute('SELECT e.ticket_id, i.name, e.event_date, e.response_hours FROM tickets e JOIN services i ON e.service_id=i.service_id ORDER BY e.ticket_id').fetchall()
    return [(*row, alarm(row[-1])) for row in rows]

if __name__ == '__main__':
    init_db()
    with connect() as conn:
        print('SQLite connected:', conn.execute('SELECT sqlite_version()').fetchone()[0])
        print('Integrity:', conn.execute('PRAGMA integrity_check').fetchone()[0])
    print('Search:', search('Mail'))
    for row in event_rows():
        print(row)
