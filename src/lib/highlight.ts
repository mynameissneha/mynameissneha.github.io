// Tiny highlighters for GraphQL queries and JSON responses. Shared by the
// build-time hero and the in-browser playground, so both look identical.

const esc = (s: string) => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
const span = (cls: string, s: string) => `<span class="tk-${cls}">${esc(s)}</span>`;

const GQL = /(#[^\n]*)|("""[\s\S]*?"""|"(?:[^"\\]|\\.)*")|(\$[A-Za-z_]\w*)|(-?\d+(?:\.\d+)?)|([A-Za-z_]\w*)(\s*:)?|([{}()[\]:!,=@]|\.\.\.)|(\s+)|(.)/g;
const GQL_KEYWORDS = new Set(['query', 'mutation', 'subscription', 'fragment', 'on', 'true', 'false', 'null']);

export function highlightGraphQL(src: string): string {
  let out = '';
  let depthParen = 0;
  for (const m of src.matchAll(GQL)) {
    const [, comment, str, variable, num, name, colon, punc, ws, other] = m;
    if (comment) out += span('comment', comment);
    else if (str) out += span('str', str);
    else if (variable) out += span('var', variable);
    else if (num) out += span('num', num);
    else if (name) {
      if (GQL_KEYWORDS.has(name)) out += span('kw', name);
      else if (colon && depthParen > 0) out += span('arg', name);
      else out += span('field', name);
      if (colon) out += span('punc', colon);
    } else if (punc) {
      if (punc === '(') depthParen++;
      if (punc === ')') depthParen = Math.max(0, depthParen - 1);
      out += span('punc', punc);
    } else if (ws) out += ws;
    else if (other) out += esc(other);
  }
  return out;
}

const JSONRE = /("(?:[^"\\]|\\.)*")(\s*:)?|(-?\d+(?:\.\d+)?(?:[eE][+-]?\d+)?)|\b(true|false|null)\b|([{}[\],])|(\s+)|(.)/g;

export function highlightJSON(src: string): string {
  let out = '';
  for (const m of src.matchAll(JSONRE)) {
    const [, str, colon, num, kw, punc, ws, other] = m;
    if (str) out += colon ? span('key', str) + span('punc', colon) : span('str', str);
    else if (num) out += span('num', num);
    else if (kw) out += span('kw', kw);
    else if (punc) out += span('punc', punc);
    else if (ws) out += ws;
    else if (other) out += esc(other);
  }
  return out;
}
