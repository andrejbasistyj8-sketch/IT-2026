\set ON_ERROR_STOP off
BEGIN;
UPDATE training.documents SET status='review' WHERE reg_no='D-001';
\echo Expected 42501, actual :SQLSTATE
ROLLBACK;
