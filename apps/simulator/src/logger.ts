import { LOG_LEVELS, type LogLevel } from './config.ts';

export type Log = (level: LogLevel, message: string) => void;

export function createLogger(minLevel: LogLevel): Log {
  const min = LOG_LEVELS.indexOf(minLevel);
  return (level, message) => {
    if (LOG_LEVELS.indexOf(level) >= min) {
      // oxlint-disable-next-line no-console
      console.error(`${new Date().toISOString()} ${level.toUpperCase()} ${message}`);
    }
  };
}
