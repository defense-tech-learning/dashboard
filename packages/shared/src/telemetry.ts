export interface Telemetry {
  unitId: string;
  ts: number;
  lat: number;
  lon: number;
  battery: number;
}

export const BATTERY_LOW_PERCENT = 30;

function isRecord(value: unknown): value is Record<string, unknown> {
  return typeof value === 'object' && value !== null && !Array.isArray(value);
}

export function isTelemetry(value: unknown): value is Telemetry {
  return (
    isRecord(value) &&
    typeof value.unitId === 'string' &&
    typeof value.ts === 'number' &&
    typeof value.lat === 'number' &&
    value.lat >= -90 &&
    value.lat <= 90 &&
    typeof value.lon === 'number' &&
    value.lon >= -180 &&
    value.lon <= 180 &&
    typeof value.battery === 'number' &&
    value.battery >= 0 &&
    value.battery <= 100
  );
}
