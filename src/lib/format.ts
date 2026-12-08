// JSON.stringify, but small objects and arrays stay on one line (Prettier-style),
// so a response reads at a glance without lots of bracket-only lines.

const inline = (v: unknown): string => {
  if (v === null || typeof v !== 'object') return JSON.stringify(v);
  if (Array.isArray(v)) return `[${v.map(inline).join(', ')}]`;
  const entries = Object.entries(v as Record<string, unknown>);
  return entries.length ? `{ ${entries.map(([k, x]) => `${JSON.stringify(k)}: ${inline(x)}`).join(', ')} }` : '{}';
};

export function compactJSON(value: unknown, width = 56, indent = '  ', depth = 0): string {
  const one = inline(value);
  if (value === null || typeof value !== 'object' || indent.length * depth + one.length <= width) return one;
  const pad = indent.repeat(depth);
  const inner = indent.repeat(depth + 1);
  const next = (v: unknown) => compactJSON(v, width, indent, depth + 1);
  if (Array.isArray(value)) return `[\n${value.map((v) => inner + next(v)).join(',\n')}\n${pad}]`;
  const body = Object.entries(value as Record<string, unknown>)
    .map(([k, v]) => `${inner}${JSON.stringify(k)}: ${next(v)}`)
    .join(',\n');
  return `{\n${body}\n${pad}}`;
}
