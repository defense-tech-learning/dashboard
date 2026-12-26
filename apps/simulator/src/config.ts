export const LOG_LEVELS = ['debug', 'info', 'warn', 'error'] as const;
export type LogLevel = (typeof LOG_LEVELS)[number];

export interface Config {
  units: number;
  intervalMs: number;
  logLevel: LogLevel;
  apiToken: string | undefined;
}

export class ConfigError extends Error {
  override name = 'ConfigError';
  readonly problems: string[];

  constructor(problems: string[]) {
    super(`Некоректна конфігурація:\n${problems.map((p) => `  - ${p}`).join('\n')}`);
    this.problems = problems;
  }
}

function readInt(
  env: NodeJS.ProcessEnv,
  name: string,
  fallback: number,
  min: number,
  max: number,
  problems: string[],
): number {
  const raw = env[name];
  if (raw === undefined || raw === '') return fallback;
  const value = Number(raw);
  if (!Number.isInteger(value) || value < min || value > max) {
    problems.push(`${name} має бути цілим числом від ${min} до ${max}, отримано "${raw}"`);
    return fallback;
  }
  return value;
}

function readLogLevel(env: NodeJS.ProcessEnv, problems: string[]): LogLevel {
  const raw = env.LOG_LEVEL ?? 'info';
  const level = LOG_LEVELS.find((l) => l === raw);
  if (level === undefined) {
    problems.push(`LOG_LEVEL має бути одним з: ${LOG_LEVELS.join(', ')}, отримано "${raw}"`);
    return 'info';
  }
  return level;
}

export function loadConfig(env: NodeJS.ProcessEnv): Config {
  const problems: string[] = [];
  const config: Config = {
    units: readInt(env, 'SIMULATOR_UNITS', 3, 1, 1000, problems),
    intervalMs: readInt(env, 'SIMULATOR_INTERVAL_MS', 1000, 50, 60_000, problems),
    logLevel: readLogLevel(env, problems),
    apiToken: env.API_TOKEN || undefined,
  };
  if (problems.length > 0) throw new ConfigError(problems);
  return Object.freeze(config);
}

export function describeConfig(config: Config): string {
  const token = config.apiToken === undefined ? 'не задано' : '***';
  return `units=${config.units}, intervalMs=${config.intervalMs}, logLevel=${config.logLevel}, apiToken=${token}`;
}
