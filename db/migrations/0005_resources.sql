CREATE TABLE resources (
  id   text PRIMARY KEY CHECK (id ~ '^[a-z_]+$'),
  name text NOT NULL CHECK (length(trim(name)) > 0),
  unit text NOT NULL CHECK (unit IN ('шт.', 'л'))
);

INSERT INTO resources (id, name, unit) VALUES
  ('battery',  'Акумулятор',   'шт.'),
  ('fuel',     'Паливо',       'л'),
  ('ammo',     'Боєкомплект',  'шт.'),
  ('repeater', 'Ретранслятор', 'шт.');

CREATE TABLE unit_resources (
  unit_id     text NOT NULL REFERENCES units(id) ON DELETE CASCADE,
  resource_id text NOT NULL REFERENCES resources(id) ON DELETE RESTRICT,
  quantity    integer NOT NULL CHECK (quantity >= 0),
  updated_at  timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (unit_id, resource_id)
);

CREATE INDEX unit_resources_resource_idx ON unit_resources (resource_id);

INSERT INTO schema_migrations (name) VALUES ('0005_resources.sql');
