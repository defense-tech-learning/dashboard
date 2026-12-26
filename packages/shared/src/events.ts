import type { UnitStatus } from './units.ts';

export interface TelemetryReceived {
  type: 'telemetry.received';
  unitId: string;
  lon: number;
  log: number;
  battery: number;
}

export interface UnitStatusChanged {
  type: 'unit.status_changed';
  unitId: string;
  from: UnitStatus;
  to: UnitStatus;
}

export interface AlertRaised {
  type: 'alert.raised';
  unitId: string;
  level: 'warning' | 'critical';
  message: string;
}

export type DashboardEvent = TelemetryReceived | UnitStatusChanged | AlertRaised;
