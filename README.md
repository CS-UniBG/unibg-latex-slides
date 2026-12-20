# UniBG Beamer theme

A LaTeX Beamer theme for University of Bergamo presentations.

```latex
\documentclass[aspectratio=43]{beamer}   % or aspectratio=169
\usetheme[department=digip, lang=en]{UniBG}

\title{A Sample Talk Title}
\author{Jane Doe}
\email{jane.doe@unibg.it}          % optional, theme command
\date{19 December 2026}            % \date{} hides it
% the institution and department names are filled in from lang= and
% department=; \institute{...} / \department{...} override them,
% \institute{} / \department{} hide them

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
| `department` | department key (see below); `logo` is an alias | `digip` |
| `lang` | `en`, `it`: title-page labels, institution and department names, logo | `en` |
| `sectionpages` | `true`, `false` | `true` |
| `logodir` | folder holding the department logo folders | `logos/` |

## Departments

`department=<key>` picks the department. Together with `lang=` it chooses:

- the **logos**, from `logos/<key>/`:

  | file | used on | version |
  |---|---|---|
  | `<lang>.pdf` | title slide (blue background) | white |
  | `<lang>-blue.pdf` | footer (grey band) | coloured |

  where `<lang>` is `en` or `it` (PDF, PNG or JPG). If the logo in the
  requested language is missing, the other language is used, with a warning.
  If both are missing, the logo is left out with a warning; the build doesn't stop.
- the **department name** on the title slide, in English or Italian.

The known departments are listed in `beamerUniBGdepartments.def`, one line each:

```latex
\unibg@department{digip}
  {Management, Information and Production Engineering}
  {Ingegneria Gestionale, dell'Informazione e della Produzione}
```

An unknown key stops the build with an error that lists the known keys.
`\departmentlogo{<key>}` in the preamble does the same as `department=<key>`.

**Adding a department:**
1. Add its line to `beamerUniBGdepartments.def`.
2. Create `logos/<key>/` and put in `en.pdf`, `en-blue.pdf`, `it.pdf`,
   `it-blue.pdf` (one language is enough to start).

SVGs must be converted to PDF first, for example with
`rsvg-convert -f pdf -o en.pdf en.svg` or
`inkscape en.svg --export-filename=en.pdf`. Logos are scaled to a fixed
height (2.52 cm on the title slide, 1.26 cm in the footer) and the width
follows, so the university mark is the same size for every department. Use
the official files as they are, without cropping or padding them: the
official logos all have the same height and only the width changes with
the department name. A logo wider than 24 cm (title slide) or 20 cm
(footer) at that height is shrunk to fit, with a warning.

Single overrides: `\titlelogo{file}` and `\footerlogo{file}` take any file,
without extension (empty = no logo).

## Other commands

`\weblink{url}{text}`, `\mail{address}` and `\coloredtext{color}{text}`.
Colours: `unibgblue`, `unibglightblue`, `unibgdarkblue`, `unibgorange`,
`unibggray`, `unibglightgray`, `unibgteal`.

## Design decisions

- **Page size.** Slides are 28 cm wide (28 × 21 cm for 4:3, 28 × 15.75 cm for
  16:9), and all sizes and positions are given for that page. Body text is
  16 pt, frame titles are 27 pt, and the title is 35 pt. The theme sets the
  font sizes itself, so the class size option (`11pt` etc.) has no effect.
- **Font.** The UniBG design uses Rubik, which has no pdfLaTeX package. The theme
  defaults to **Inter**, the closest packaged sans-serif in proportions, x-height and
  weight. To use the real Rubik, switch to XeLaTeX/LuaLaTeX:
  `\usetheme[font=none]{UniBG}` + `\usepackage{fontspec}\setsansfont{Rubik}`.
- **Logos.** Each department's logos are stored as SVG and PDF in
  `logos/<key>/`, one white and one coloured version per language.
- **Frames** are top-aligned by default. `[c]` still works per frame.
- **Blocks, frame subtitles and enumerate/description styling** use the same
  palette.
