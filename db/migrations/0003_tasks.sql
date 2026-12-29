CREATE TABLE tasks (
  id         uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  zone_id    uuid NOT NULL REFERENCES zones(id) ON DELETE RESTRICT,
  title      text NOT NULL CHECK (length(trim(title)) > 0),
  status     text NOT NULL DEFAULT 'new'
             CHECK (status IN ('new', 'in_progress', 'done')),
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE task_units (
  task_id uuid NOT NULL REFERENCES tasks(id) ON DELETE CASCADE,
  unit_id text NOT NULL REFERENCES units(id) ON DELETE RESTRICT,
  PRIMARY KEY (task_id, unit_id)
);

CREATE INDEX tasks_open_zone_idx ON tasks (zone_id, created_at DESC) WHERE status <> 'done';
CREATE INDEX task_units_unit_idx ON task_units (unit_id);

INSERT INTO schema_migrations (name) VALUES ('0003_tasks.sql');
