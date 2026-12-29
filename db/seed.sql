INSERT INTO zones (name) VALUES ('Регіон Схід');

INSERT INTO zones (name, parent_id) VALUES
  ('Район Покровськ', (SELECT id FROM zones WHERE name = 'Регіон Схід'));

INSERT INTO zones (name, parent_id) VALUES
  ('Сектор 4', (SELECT id FROM zones WHERE name = 'Район Покровськ')),
  ('Сектор 7', (SELECT id FROM zones WHERE name = 'Район Покровськ'));

INSERT INTO units (id, zone_id, name, status) VALUES
  ('U-001', (SELECT id FROM zones WHERE name = 'Сектор 4'), 'Бригада-7', 'active'),
  ('U-002', (SELECT id FROM zones WHERE name = 'Сектор 4'), 'Дрон-12', 'offline'),
  ('U-003', (SELECT id FROM zones WHERE name = 'Сектор 7'), 'Дрон-21', 'repair'),
  ('U-004', (SELECT id FROM zones WHERE name = 'Сектор 7'), 'Бригада-9', 'active');

INSERT INTO tasks (zone_id, title, status) VALUES
  ((SELECT id FROM zones WHERE name = 'Сектор 4'), 'Перевірити маршрут', 'in_progress'),
  ((SELECT id FROM zones WHERE name = 'Сектор 7'), 'Замінити акумулятор', 'new'),
  ((SELECT id FROM zones WHERE name = 'Сектор 7'), 'Огляд периметра', 'done');

INSERT INTO task_units (task_id, unit_id) VALUES
  ((SELECT id FROM tasks WHERE title = 'Перевірити маршрут'), 'U-001'),
  ((SELECT id FROM tasks WHERE title = 'Перевірити маршрут'), 'U-002'),
  ((SELECT id FROM tasks WHERE title = 'Замінити акумулятор'), 'U-003'),
  ((SELECT id FROM tasks WHERE title = 'Огляд периметра'), 'U-004');

INSERT INTO alerts (unit_id, zone_id, level, message, created_at) VALUES
  ('U-002', (SELECT id FROM zones WHERE name = 'Сектор 4'), 'critical', 'Дрон-12: втрата зв''язку', now() - interval '10 minutes'),
  ('U-002', (SELECT id FROM zones WHERE name = 'Сектор 4'), 'warning', 'Дрон-12: низький заряд', now() - interval '1 hour'),
  ('U-001', (SELECT id FROM zones WHERE name = 'Сектор 4'), 'warning', 'Бригада-7: відхилення від маршруту', now() - interval '30 minutes'),
  ('U-003', (SELECT id FROM zones WHERE name = 'Сектор 7'), 'critical', 'Дрон-21: несправність камери', now() - interval '5 minutes');

INSERT INTO unit_resources (unit_id, resource_id, quantity) VALUES
  ('U-004', 'battery', 4),
  ('U-004', 'fuel', 20);