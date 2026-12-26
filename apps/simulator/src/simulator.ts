import { setInterval } from 'node:timers/promises';
import type { Telemetry } from '@dashboard/shared';

export interface SimulateOptions {
  units: number;
  intervalMs: number;
  signal: AbortSignal;
}

export async function* simulate({
  units,
  intervalMs,
  signal,
}: SimulateOptions): AsyncGenerator<Telemetry> {
  const state = Array.from({ length: units }, (_, i) => ({
    unitId: `U-${String(i + 1).padStart(3, '0')}`,
    lat: 50.45 + i * 0.001,
    lon: 30.52 + i * 0.001,
    battery: 100,
  }));

  for await (const _ of setInterval(intervalMs, null, { signal })) {
    for (const unit of state) {
      unit.lat += (Math.random() - 0.5) * 0.0002;
      unit.lon += (Math.random() - 0.5) * 0.0002;
      unit.battery = Math.max(0, unit.battery - Math.random() * 0.5);
      yield {
        unitId: unit.unitId,
        ts: Date.now(),
        lat: Number(unit.lat.toFixed(6)),
        lon: Number(unit.lon.toFixed(6)),
        battery: Math.round(unit.battery),
      };
    }
  }
}
