# idnlink

Links to addresses with Arabic and other non-Latin domain names, for LaTeX.

```latex
\usepackage{idnlink}

\idnurl{موقع.مصر}
\idnurl[show=both]{https://bücher.example/über-uns}
\idnurl[text=our website]{موقع.مصر}
\idnurl{info@موقع.مصر}
```

A domain name can be written in Arabic, Cyrillic, Greek, Chinese and many other
scripts. A link in a PDF can hold only ASCII, so the same name has to be there as
`xn--4gbrim.xn--wgbh1c`. The package shows the address as people write it and puts
the ASCII form in the link. The conversion is done in TeX, with no other program and
no shell escape, and is the same in pdfLaTeX, XeLaTeX and LuaLaTeX.

| Command | What it does |
|---|---|
| `\idnurl[options]{address}` | writes the address and links it |
| `\idntoascii{address}{\macro}` | stores the ASCII form, for a QR code or another package |
| `\idnsetup{options}` | sets the options for the rest of the group |

Options: `show=typed`, `show=ascii` or `show=both`; `text=words`; `scheme=https`.

The documentation is in `idnlink-doc.pdf`.

## Requirements

LaTeX from June 2022 or later, and hyperref.

## Tests

The tests run with three engines on TeX Live from 2022 to today: fixed addresses, 400
names made at random and compared with Python's own Punycode, and the links read back
from a finished PDF. In a clone of <https://github.com/arabyhost/idnlink>:

```bash
bash tests/run.sh
```

## Home page

<https://arabyhost.com/en/tools/punycode-converter/> converts one name by hand, in
either direction. Questions and faults: <https://github.com/arabyhost/idnlink/issues>.

## Licence

Copyright 2026 ArabyHost <support@arabyhost.com>.

This material is subject to the LaTeX Project Public License, version 1.3c or later:
<https://www.latex-project.org/lppl/>. The maintainer is ArabyHost.

The package was written with the help of an AI assistant (Claude).
