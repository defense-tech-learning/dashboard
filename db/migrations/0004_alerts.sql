CREATE TABLE alerts (
  id         uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  unit_id    text NOT NULL REFERENCES units(id) ON DELETE CASCADE,
  zone_id    uuid NOT NULL REFERENCES zones(id) ON DELETE RESTRICT,
  level      text NOT NULL CHECK (level IN ('warning', 'critical')),
  message    text NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE FUNCTION alerts_zone_matches_unit() RETURNS trigger
LANGUAGE plpgsql AS $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM units WHERE id = NEW.unit_id AND zone_id = NEW.zone_id
  ) THEN
    RAISE EXCEPTION 'зона тривоги не збігається із зоною юніта'
      USING ERRCODE = 'check_violation';
  END IF;
  RETURN NEW;
END;
$$;

CREATE TRIGGER alerts_zone_check
  BEFORE INSERT ON alerts
  FOR EACH ROW EXECUTE FUNCTION alerts_zone_matches_unit();
  
CREATE INDEX alerts_zone_created_idx ON alerts (zone_id, created_at DESC);
CREATE INDEX alerts_unit_created_idx ON alerts (unit_id, created_at DESC);

INSERT INTO schema_migrations (name) VALUES ('0004_alerts.sql');
