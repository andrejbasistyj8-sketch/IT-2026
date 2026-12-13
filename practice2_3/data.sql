BEGIN;
INSERT INTO departments VALUES
(1, 'Department A', 'Office A', 'active'),
(2, 'Department B', 'Office B', 'active'),
(3, 'Department C', 'Office C', 'active'),
(4, 'Department D', 'Office D', 'inactive'),
(5, 'Department E', 'Office E', 'active');
INSERT INTO specialists VALUES
(1, 'Specialist A', 'Hardware', 'active'),
(2, 'Specialist B', 'Software', 'active'),
(3, 'Specialist C', 'Access', 'active'),
(4, 'Specialist D', 'Network', 'active'),
(5, 'Specialist E', 'Support', 'inactive');
INSERT INTO services VALUES
(1, 'Mail', 1, 4),
(2, 'File share', 2, 8),
(3, 'Helpdesk', 3, 12),
(4, 'Portal', 4, 24),
(5, 'Office network', 5, 6);
INSERT INTO tickets VALUES
(1, 4, 1, '2026-11-18', 2),
(2, 5, 2, '2026-11-19', 11),
(3, 1, 3, '2026-11-20', 6),
(4, 2, 4, '2026-11-21', 27),
(5, 3, 5, '2026-11-22', 3),
(6, 4, 1, '2026-11-23', 15),
(7, 5, 2, '2026-11-24', 9);
COMMIT;
