CREATE TABLE units (
  id         text PRIMARY KEY CHECK (id ~ '^U-[0-9]{3,4}$'),
  zone_id    uuid NOT NULL REFERENCES zones(id) ON DELETE RESTRICT,
  name       text NOT NULL CHECK (length(trim(name)) > 0),
  status     text NOT NULL DEFAULT 'active'
             CHECK (status IN ('active', 'offline', 'repair')),
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX units_zone_idx ON units (zone_id);

INSERT INTO schema_migrations (name) VALUES ('0002_units.sql');
