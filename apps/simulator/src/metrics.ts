import { monitorEventLoopDelay } from 'node:perf_hooks';

const RESOLUTION_MS = 20;
const REPORT_EVERY_MS = 5000;

export function startMetrics(report: (message: string) => void): () => void {
  const histogram = monitorEventLoopDelay({ resolution: RESOLUTION_MS });
  histogram.enable();

  const timer = setInterval(() => {
    const p99ms = histogram.percentile(99) / 1e6;
    const heapMb = process.memoryUsage().heapUsed / 1024 / 1024;
    report(`p99 event loop: ${p99ms.toFixed(1)} мс, heapUsed: ${heapMb.toFixed(1)} МБ`);
    histogram.reset();
  }, REPORT_EVERY_MS);

  return () => {
    clearInterval(timer);
    histogram.disable();
  };
}
