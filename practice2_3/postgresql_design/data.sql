BEGIN;
SET LOCAL search_path TO training, public;
INSERT INTO departments(name) VALUES ('Helpdesk'),('Services'),('Support');
INSERT INTO document_types(name) VALUES ('Report'),('Memo'),('Request');
INSERT INTO documents(reg_no,title,created_on,department_id,type_id,status) VALUES
('D-001','Service register','2026-11-24',1,3,'approved'),
('D-002','Ticket summary','2026-11-25',2,1,'review'),
('D-003','Support memo','2026-11-26',3,2,'approved'),
('D-004','Access request','2026-11-27',1,3,'draft'),
('D-005','SLA review','2026-11-28',2,1,'draft');
INSERT INTO tags(name) VALUES ('review'),('internal'),('urgent'),('archive');
INSERT INTO document_tags VALUES (1,1),(1,2),(2,1),(3,4),(4,3),(5,2),(5,4);
COMMIT;
