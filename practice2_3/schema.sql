PRAGMA foreign_keys = ON;
BEGIN;
CREATE TABLE departments (department_id INTEGER PRIMARY KEY, name TEXT NOT NULL, location TEXT NOT NULL, status TEXT NOT NULL CHECK(status IN ('active','inactive')));
CREATE TABLE specialists (specialist_id INTEGER PRIMARY KEY, name TEXT NOT NULL, specialty TEXT NOT NULL, status TEXT NOT NULL CHECK(status IN ('active','inactive')));
CREATE TABLE services (service_id INTEGER PRIMARY KEY, name TEXT NOT NULL, department_id INTEGER NOT NULL REFERENCES departments(department_id), sla_hours INTEGER NOT NULL CHECK(sla_hours >= 0));
CREATE TABLE tickets (ticket_id INTEGER PRIMARY KEY, specialist_id INTEGER NOT NULL REFERENCES specialists(specialist_id), service_id INTEGER NOT NULL REFERENCES services(service_id), event_date TEXT NOT NULL, response_hours INTEGER NOT NULL CHECK(response_hours >= 0));
COMMIT;
