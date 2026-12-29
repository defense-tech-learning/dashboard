INSERT INTO zones (name, parent_id)
SELECT 'Сектор ' || g, (SELECT id FROM zones WHERE name = 'Район Покровськ')
FROM generate_series(100, 199) g;

INSERT INTO units (id, zone_id, name)
SELECT 'U-' || (1000 + row_number() OVER ()),
       z.id,
       'Дрон-' || (1000 + row_number() OVER ())
FROM zones z CROSS JOIN generate_series(1, 4)
WHERE z.name ~ '^Сектор 1[0-9]{2}$';

INSERT INTO alerts (unit_id, zone_id, level, message, created_at)
SELECT u.id, u.zone_id,
       CASE WHEN random() < 0.1 THEN 'critical' ELSE 'warning' END,
       u.name || ': тестова подія',
       now() - random() * interval '30 days'
FROM units u CROSS JOIN generate_series(1, 2500)
WHERE u.id ~ '^U-1[0-9]{3}$';

INSERT INTO tasks (zone_id, title, status, created_at)
SELECT z.id, 'Завдання ' || g,
       (ARRAY['new', 'in_progress', 'done', 'done', 'done'])[1 + floor(random() * 5)::int],
       now() - random() * interval '90 days'
FROM zones z CROSS JOIN generate_series(1, 2000) g
WHERE z.name ~ '^Сектор 1[0-9]{2}$';

ANALYZE;
