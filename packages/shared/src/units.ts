export const UNIT_STATUSES = ['active', 'offline', 'repair'] as const;

export type UnitStatus = (typeof UNIT_STATUSES)[number];

export interface Unit {
  id: string;
  name: string;
  status: UnitStatus;
  createdAt: number;
}

export function isUnitStatus(value: unknown): value is UnitStatus {
  return typeof value === 'string' && (UNIT_STATUSES as readonly string[]).includes(value);
}
