"""A deliberately small Markdown subset, enough for this site's own pages.

Supported: `#`–`####` headings, paragraphs, `-` and `1.` lists (one level), fenced code
blocks (```lean / ```sh / ```), `> ` notes, inline `code`, **bold**, *italic*,
[text](url), and $…$ maths, which is passed through untouched for KaTeX.
Everything else is escaped. The input is our own files, never user content.
"""

from __future__ import annotations

import html
import re

_INLINE = re.compile(
    r"(?P<code>`[^`]+`)"
    r"|(?P<math>\$[^$]+\$)"
    r"|(?P<link>\[(?P<ltext>[^\]]+)\]\((?P<lurl>[^)\s]+)\))"
    r"|(?P<bold>\*\*(?P<btext>.+?)\*\*)"
    r"|(?P<ital>(?<![\w*])\*(?P<itext>[^*\s][^*]*?)\*(?![\w*]))"
)


def inline(text: str) -> str:
    out, pos = [], 0
    for m in _INLINE.finditer(text):
        out.append(html.escape(text[pos:m.start()], quote=False))
        if m.group("code"):
            out.append(f"<code>{html.escape(m.group('code')[1:-1], quote=False)}</code>")
        elif m.group("math"):
            out.append(html.escape(m.group("math"), quote=False))
        elif m.group("link"):
            url = html.escape(m.group("lurl"))
            out.append(f'<a href="{url}">{inline(m.group("ltext"))}</a>')
        elif m.group("bold"):
            out.append(f"<strong>{inline(m.group('btext'))}</strong>")
        else:
            out.append(f"<em>{inline(m.group('itext'))}</em>")
        pos = m.end()
    out.append(html.escape(text[pos:], quote=False))
    return "".join(out)


def slug(text: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", text.lower()).strip("-")


def render(md: str, code_renderer=None) -> str:
    """Render Markdown to HTML. `code_renderer(lang, code)` may return HTML for a block."""
    lines = md.splitlines()
    out: list[str] = []
    para: list[str] = []
    i = 0

    def flush():
        if para:
            out.append(f"<p>{inline(' '.join(para))}</p>")
            para.clear()

    while i < len(lines):
        line = lines[i]
        stripped = line.strip()
        if stripped.startswith("```"):
            flush()
            lang = stripped[3:].strip()
            body = []
            i += 1
            while i < len(lines) and not lines[i].strip().startswith("```"):
                body.append(lines[i])
                i += 1
            code = "\n".join(body)
            rendered = code_renderer(lang, code) if code_renderer else None
            out.append(rendered or f"<pre><code>{html.escape(code, quote=False)}</code></pre>")
        elif m := re.match(r"(#{1,4})\s+(.*)", stripped):
            flush()
            level = len(m.group(1))
            out.append(f'<h{level} id="{slug(m.group(2))}">{inline(m.group(2))}</h{level}>')
        elif re.match(r"[-*]\s+", stripped) or re.match(r"\d+\.\s+", stripped):
            flush()
            ordered = bool(re.match(r"\d+\.", stripped))
            tag = "ol" if ordered else "ul"
            items: list[str] = []
            pat = r"\d+\.\s+" if ordered else r"[-*]\s+"
            while i < len(lines) and lines[i].strip():
                s = lines[i].strip()
                if re.match(pat, s):
                    items.append(re.sub(pat, "", s, count=1))
                else:  # continuation line
                    items[-1] += " " + s
                i += 1
            out.append(f"<{tag}>" + "".join(f"<li>{inline(x)}</li>" for x in items) + f"</{tag}>")
            continue
        elif stripped.startswith(">"):
            flush()
            body = []
            while i < len(lines) and lines[i].strip().startswith(">"):
                body.append(lines[i].strip()[1:].strip())
                i += 1
            out.append(f'<aside class="note">{render(chr(10).join(body), code_renderer)}</aside>')
            continue
        elif not stripped:
            flush()
        else:
            para.append(stripped)
        i += 1
    flush()
    return "\n".join(out)
