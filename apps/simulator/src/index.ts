import { Readable } from 'node:stream';
import { pipeline } from 'node:stream/promises';
import { ConfigError, describeConfig, loadConfig, type Config } from './config.ts';
import { createLogger } from './logger.ts';
import { toNdjson } from './ndjson.ts';
import { simulate } from './simulator.ts';
import { validate } from './validate.ts';
import { startMetrics } from './metrics.ts';

const SHUTDOWN_TIMEOUT_MS = 10_000;

let config: Config;
try {
  config = loadConfig(process.env);
} catch (err) {
  if (err instanceof ConfigError) {
    // oxlint-disable-next-line no-console
    console.error(err.message);
    process.exit(1);
  }
  throw err;
}

const log = createLogger(config.logLevel);
log('info', `Симулятор запущено: ${describeConfig(config)}`);

const controller = new AbortController();
for (const signal of ['SIGINT', 'SIGTERM'] as const) {
  process.once(signal, () => {
    log('info', `Отримано ${signal}, зупиняємо симулятор`);
    controller.abort();
    setTimeout(() => {
      log('error', 'Не встигли зупинитися вчасно, виходимо примусово');
      process.exit(1);
    }, SHUTDOWN_TIMEOUT_MS).unref();
  });
}

const stopMetrics = startMetrics((message) => log('debug', message));
try {
  await pipeline(
    Readable.from(
      simulate({ units: config.units, intervalMs: config.intervalMs, signal: controller.signal }),
    ),
    validate,
    toNdjson,
    process.stdout,
    { signal: controller.signal },
  );
} catch (err) {
  if (!(err instanceof Error && err.name === 'AbortError')) {
    log('error', `Симулятор впав: ${err instanceof Error ? err.message : String(err)}`);
    process.exitCode = 1;
  }
} finally {
  stopMetrics();
}
log('info', 'Симулятор зупинено');
