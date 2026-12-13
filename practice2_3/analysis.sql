-- 1. WHERE
SELECT name,status FROM departments WHERE status='active' ORDER BY department_id;
-- 2. COUNT
SELECT COUNT(*) AS total FROM tickets;
-- 3. JOIN
SELECT i.name AS object, e.event_date, e.response_hours FROM tickets e JOIN services i ON e.service_id=i.service_id ORDER BY e.ticket_id;
