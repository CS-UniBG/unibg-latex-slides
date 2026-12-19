# UniBG Beamer theme

A LaTeX Beamer theme for University of Bergamo presentations, converted from
the UniBG Typst/Touying template (`digip.typ`, logos in `assets/`).

```latex
\documentclass[aspectratio=43]{beamer}   % or aspectratio=169
\usetheme{UniBG}

\title{A Sample Talk Title}
\author{Jane Doe}
\email{jane.doe@unibg.it}          % optional, theme command
\date{19 December 2026}            % \date{} hides it
\institute{University of Bergamo}  % optional
\department{Management, Information and Production Engineering} % optional

\begin{document}
\maketitle                         % blue title slide, no footer
\section{Introduction}             % automatic grey section slide
\begin{frame}{First slide} ... \end{frame}
\end{document}
```

Build with `pdflatex` **twice** (or `latexmk -pdf demo`): the title page is
placed with TikZ `remember picture`, and the `n/N` slide total needs the second run.
`demo.tex` shows every slide type.

## Options

`\usetheme[<options>]{UniBG}`

| option | values | default |
|---|---|---|
| `font` | `inter`, `roboto`, `opensans`, `sourcesans`, `fira`, `helvet`, `none` | `inter` |
| `lang` | `en`, `it` (title-page labels Institution/Department) | `en` |
| `sectionpages` | `true`, `false` | `true` |
| `logo` | department logo set (see below) | `digip` |
| `logodir` | folder holding the logo PDFs | `logos/` |

## Department logos

Each department has a logo set of two files in `logos/` (PDF, PNG or JPG):

| file | used on | version |
|---|---|---|
| `logos/<name>.pdf` | title slide (blue background) | white |
| `logos/<name>-blue.pdf` | footer (grey band) | coloured |

Pick the set with `\usetheme[logo=<name>]{UniBG}` (default `digip`), or with
`\departmentlogo{<name>}` in the preamble. To add a department, drop its two
files into `logos/`. SVGs must be converted to PDF first, for example with Typst: a
one-line `.typ` file containing `#set page(width: auto, height: auto, margin: 0pt)` and
`#image("logo.svg")`. Logos are scaled to fit the DIGIP logo's box (13 × 2.52 cm
on the title slide, 6.5 × 1.26 cm in the footer) with their proportions kept. A
missing file gives a warning and is left out instead of stopping the build.

Single overrides: `\titlelogo{file}` and `\footerlogo{file}` take any file
(empty = no logo).

## Other commands

`\weblink{url}{text}`, `\mail{address}` and `\coloredtext{color}{text}` match the
Typst helpers. Colours: `unibgblue`, `unibglightblue`, `unibgdarkblue`,
`unibgorange`, `unibggray`, `unibglightgray`, `unibgteal`.

## Design decisions

- **Page size.** Slides are 28 cm wide, the same as the Typst template (28 × 21 cm
  for 4:3, 28 × 15.75 cm for 16:9), so all Typst sizes and positions carry over
  unchanged. Body text is 16 pt, frame titles are 27 pt, and the title is 35 pt. The
  theme sets the font sizes itself, so the class size option (`11pt` etc.) has no effect.
- **Font.** The Typst template uses Rubik, which has no pdfLaTeX package. The theme
  defaults to **Inter**, the closest packaged sans-serif in proportions, x-height and
  weight. To use the real Rubik, switch to XeLaTeX/LuaLaTeX:
  `\usetheme[font=none]{UniBG}` + `\usepackage{fontspec}\setsansfont{Rubik}`.
- **Logos.** The SVGs in `assets/` are converted to PDF in `logos/` (with Typst).
  The title slide uses `digip.pdf` and the footer uses `digip-blue.pdf`.
- **Frames** are top-aligned by default, as in Typst. `[c]` still works per frame.
- **Not in the Typst template** (added in the same palette): blocks, frame
  subtitles, enumerate/description styling.
