CREATE TABLE zones (
  id         uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  parent_id  uuid REFERENCES zones(id) ON DELETE RESTRICT,
  name       text NOT NULL CHECK (length(trim(name)) > 0),
  created_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT zones_not_self_parent CHECK (parent_id IS NULL OR parent_id <> id)
);
CREATE FUNCTION zones_no_cycle() RETURNS trigger
LANGUAGE plpgsql AS $$
BEGIN
  IF NEW.parent_id IS NULL THEN
    RETURN NEW;
  END IF;
  IF EXISTS (
    WITH RECURSIVE up AS (
      SELECT id, parent_id FROM zones WHERE id = NEW.parent_id
      UNION ALL
      SELECT z.id, z.parent_id FROM zones z JOIN up u ON z.id = u.parent_id
    )
    SELECT 1 FROM up WHERE id = NEW.id
  ) THEN
    RAISE EXCEPTION 'зона не може бути батьком самої себе через ланцюжок'
      USING ERRCODE = 'check_violation';
  END IF;
  RETURN NEW;
END;
$$;

CREATE TRIGGER zones_no_cycle_check
  BEFORE INSERT OR UPDATE OF parent_id ON zones
  FOR EACH ROW EXECUTE FUNCTION zones_no_cycle();

INSERT INTO schema_migrations (name) VALUES ('0001_zones.sql');