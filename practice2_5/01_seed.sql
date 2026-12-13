BEGIN;
CREATE SCHEMA training;
SET LOCAL search_path TO training, public;
CREATE TABLE departments (department_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY, name text NOT NULL UNIQUE);
CREATE TABLE document_types (type_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY, name text NOT NULL UNIQUE);
CREATE TABLE documents (document_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY, reg_no text NOT NULL UNIQUE, title text NOT NULL, created_on date NOT NULL, department_id integer NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT, type_id integer NOT NULL REFERENCES document_types(type_id) ON DELETE RESTRICT, status text NOT NULL DEFAULT 'draft' CHECK (status IN ('draft','review','approved')));
CREATE TABLE tags (tag_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY, name text NOT NULL UNIQUE);
CREATE TABLE document_tags (document_id integer REFERENCES documents(document_id) ON DELETE CASCADE, tag_id integer REFERENCES tags(tag_id) ON DELETE RESTRICT, PRIMARY KEY(document_id,tag_id));
CREATE INDEX idx_documents_department ON documents(department_id);
CREATE INDEX idx_documents_type ON documents(type_id);
CREATE INDEX idx_document_tags_tag ON document_tags(tag_id);
COMMIT;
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
