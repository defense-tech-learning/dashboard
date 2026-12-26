import { isTelemetry, type Telemetry } from '@dashboard/shared';

export async function* validate(items: AsyncIterable<Telemetry>): AsyncGenerator<Telemetry> {
  for await (const t of items) {
    if (!isTelemetry(t)) {
      throw new Error(`Симулятор згенерував некоректний запис: ${JSON.stringify(t)}`);
    }
    yield t;
  }
}
