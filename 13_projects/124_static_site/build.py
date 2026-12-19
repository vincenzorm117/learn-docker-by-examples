"""Turns every pages/NAME.txt into site/NAME.html.

The first line of a page is its title, and each other line a paragraph.
"""

import html
import pathlib

TEMPLATE = """<!DOCTYPE html>
<html>
<head><title>{title}</title></head>
<body>
<h1>{title}</h1>
{body}
<p><a href="index.html">Home</a> | <a href="about.html">About</a></p>
</body>
</html>
"""

site = pathlib.Path("site")
site.mkdir(exist_ok=True)
for page in sorted(pathlib.Path("pages").glob("*.txt")):
    title, *lines = page.read_text().splitlines()
    body = "\n".join(f"<p>{html.escape(line)}</p>" for line in lines if line.strip())
    out = site / (page.stem + ".html")
    out.write_text(TEMPLATE.format(title=html.escape(title), body=body))
    print(f"built {out}")
