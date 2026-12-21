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

## Options

`\usetheme[<options>]{UniBG}`

| option | values | default |
|---|---|---|
| `font` | `inter`, `roboto`, `opensans`, `sourcesans`, `fira`, `helvet`, `none` (doesn't support Rubik at the moment, which is UniBG's official font)| `inter` |
| `department` | department key (see below) | `digip` |
| `lang` | `en`, `it` | `en` |
| `sectionpages` | `true`, `false` | `true` |

## Departments

`department=<key>` picks the department. Together with `lang=` it chooses:

- the departments, which are listed in `beamerUniBGdepartments.def`. Department-specific title slide can be loaded using the following keys:

  | department | department key |
  |---|---|
  | Giurisprudenza | `dgiu`|
  | Ingegneria e Scienze Applicate | `disa`|
  | Ingegneria Gestionale, dell'Informazione e della Produzione | `digip` (default)|
  | Lettere, Filosofia, Comunicazione | `dlfc`|
  | Lingue, Letterature e Culture Straniere | `dllcs`|
  | Scienze Aziendali | `dipsa`|
  | Scienze Economiche | `dse`|
  | Scienze Umane e Sociali | `dsus`|

  An unknown department key stops the build with an error.

- **logos** and the language of the title slide:

  | language | value |
  |---|---|
  | Italian | `it` |
  | English | `en` (default) |

  An unknown language key doesn't stop the build with an error. Just loads everything in English.

Note, if both are missing, the build doesn't stop and loads everything for DIGIP and in English .

## How to get started

Clone the repo on your machine:

```
git clone https://github.com/CS-UniBG/unibg-latex-slides.git
cd unibg-latex-slides/
```

See `demo.tex` for an example that shows every slide type.

Build with `pdflatex` **twice** (or `latexmk -pdf demo`): the title page is
placed with TikZ `remember picture`, and the `n/N` slide total needs the second run.

For Overleaf users, download as a zip from GitHub, and upload to Overleaf. 

If you are using VS Code, make sure that the LaTeX Workshop extension is installed.

## Supported commands

- `\weblink{url}{text}`, 
- `\mail{address}`, 
- `\coloredtext{color}{text}`. Colours supported: 
  - `unibgblue`, 
  - `unibglightblue`, 
  - `unibgdarkblue`, 
  - `unibgorange`,
  - `unibggray`, 
  - `unibglightgray`, 
  - `unibgteal`.

## Slide specifications

- **Page size.** Slides are 28 cm wide (28 × 21 cm for 4:3, 28 × 15.75 cm for
  16:9), and all sizes and positions are given for that page. Body text is
  16 pt, frame titles are 27 pt, and the title is 35 pt. The theme sets the
  font sizes itself, so the class size option (`11pt` etc.) has no effect.
- **Font.** The UniBG design uses Rubik, which has no pdfLaTeX package. The theme
  defaults to **Inter**, the closest packaged sans-serif in proportions, x-height and
  weight.
- **Logos.** Each department's logos are stored as SVG and PDF in
  `logos/<key>/`, one white and one coloured version per language.
- **Frames** are top-aligned by default. `[c]` still works per frame.
- **Blocks, frame subtitles and enumerate/description styling** use the same
  palette.

## Roadmap

Planned or under consideration (suggestions welcome in the issues):

- [ ] **Rubik font** through an optional XeLaTeX/LuaLaTeX mode, so the slides
      can use UniBG's official typeface. pdfLaTeX stays the default.
- [ ] **More slide types**, such as title slide for MSc/PhD defense,
      and a full-bleed image slide.
- [ ] **Continuous integration**: build `demo.tex` on every pull request and
      attach the PDF.

## Releases

There is no tagged release yet: the `main` branch is the current version.

## Contributing

Sharing the template is a way of contributing to the project. If you know someone at UniBG who could benefit from this template, please feel free to share it. And, if you find this template useful, consider giving it a ⭐ on GitHub! Stars help others find the repo, because GitHub uses them when ranking search results and suggestions.

Technical contributions are welcome. Before contributing, make sure:

- **Bugs and requests:** open an
  [issue](https://github.com/CS-UniBG/unibg-latex-slides/issues). For layout
  problems, include a minimal `.tex` file and a screenshot.
- **Changes:** fork the repo, make your change on a branch and open a pull
  request. Before submitting, build `demo.tex` with `pdflatex` (twice) and
  check that it compiles without errors and that every slide type still looks
  right.
- **Style:** keep the theme pdfLaTeX-compatible, and keep colours and fonts in
  their own files (`beamercolorthemeUniBG.sty`, `beamerfontthemeUniBG.sty`).

## License

The theme files (`*.sty`, `*.def`, `demo.tex`) are distributed under the
[LaTeX Project Public License, version 1.3c](https://www.latex-project.org/lppl/lppl-1-3c/)
or later. See [`LICENSE`](LICENSE).

The University of Bergamo name, logos and visual identity (everything under
`logos/`) are **not** covered by this license. They belong to
the University of Bergamo and are included only so the theme can be used for
university presentations. This is an **unofficial project**, *not* endorsed by the
university.

## Acknowledgement

- The design is converted from a UniBG slide template written in
  [Typst](https://typst.app/) with the [Touying](https://touying-typ.github.io/)
  package (`digip.typ`). Thanks to the authors of Touying and [Michele Beretta](https://github.com/micheleberetta98).
- [Inter](https://ctan.org/pkg/inter) by Rasmus Andersson provides the default font.
- Built on [Beamer](https://ctan.org/pkg/beamer) and
  [TikZ/PGF](https://ctan.org/pkg/pgf).

## Associated resources
- Other open-source resources that our group has to offer:

  | type | languages | link |
  |---|---|---|
  | Thesis | LaTeX | [Link](https://codeberg.org/skjaldmaer/unibg-thesis-template) |
  | Thesis, slides | LaTeX, Typst | [Link](https://codeberg.org/skjaldmaer/unibg-typst)| 

- [Beamer user guide](https://ctan.org/pkg/beamer): all standard Beamer
  commands (overlays, blocks, columns) work with this theme.
- [Overleaf documentation on Beamer](https://www.overleaf.com/learn/latex/Beamer):
  introduction for first-time Beamer users.