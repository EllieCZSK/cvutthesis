# cvutthesis

A LaTeX template for theses at the Czech Technical University in Prague (ČVUT).
It needs LuaLaTeX (the default) or XeLaTeX and produces a PDF/A file ready for KOS/DSpace.

## Quick start

1. Install TeX Live (or MiKTeX), then the packages the template needs:
   - Windows: `powershell -ExecutionPolicy Bypass -File tools\install-tex-packages.ps1`
   - Linux/macOS: `sh tools/install-tex-packages.sh`
2. Fill in your details at the top of `thesis.tex`.
3. Build: `latexmk` (or `latexmk -xelatex`). The result is `thesis.pdf`.

When the build finishes, latexmk lists any warnings from your text (overfull lines,
missing references). The template itself builds with none.

| Command | What it does |
|---|---|
| `latexmk` | build with LuaLaTeX |
| `latexmk -xelatex` | build with XeLaTeX |
| `latexmk -pvc` | rebuild every time you save |
| `latexmk -c` | delete the `build/` helper files (`-C` also deletes the PDF) |

## Where things go

```
thesis.tex          your details + the order of all parts
front/              pages before the introduction
  acknowledgements.tex, declaration.tex, abstract.tex
  abbreviations.tex   list of abbreviations (just before the introduction)
  acronyms.tex        optional smart acronyms
chapters/           one file per chapter
appendices/         one file per appendix
figures/            images (\includegraphics{name} finds them here)
bibliography.bib    your sources
fonts/              CTU's Technika font for headings (not redistributable)
cvutthesis.cls      the class: all the styling, in one file
tools/              package installers
```

**New chapter:** create `chapters/methods.tex` starting with `\chapter{Methods}` and add
`\input{chapters/methods}` to `thesis.tex` where it belongs.

## Settings

Class options: `\documentclass[czech]{cvutthesis}`, or `english` / `slovak`. Add
`second=<language>` for the language of the second abstract (default English,
Czech for English theses) and `oneside` for a one-sided PDF without blank pages.

Commands with two arguments take `{main language}{second language}`:
`\title`, `\subtitle`, `\department`, `\programme`, `\specialisation`, `\keywords`.
The title page shows every field in both languages: the second one in grey underneath
(names that are the same in both, like Czech and Slovak faculty names, appear once).
The rest: `\author`, `\supervisor`, `\consultant`, `\thesistype{B|M|D}`,
`\faculty{F1…F8|KU|CIIRC|MUVS}`, `\submissiondate{day}{month}{year}`,
`\assignment{zadani.pdf}` (the assignment PDF from KOS, inserted after the title page).

## Abbreviations

- **Simple:** type them into `front/abbreviations.tex`, one per line: `CPU & Central Processing Unit \\`.
- **Smart:** define them in `front/acronyms.tex`, write `\ac{cpu}` in the text (the first
  use is spelled out, later ones are short), and put `\printacronyms` in
  `front/abbreviations.tex` instead of the list.

## Other features

- **Citations:** `\cite{key}`, formatted according to ČSN ISO 690 (biblatex + biber).
- **Code:** `\begin{code}[language=Python] … \end{code}`, inline `\inlinecode|x = 1|`.
  LuaLaTeX highlights the syntax (piton: Python, C, OCaml, SQL). XeLaTeX shows plain
  code, because the listings package mangles Czech letters there.
- **Theorems:** `theorem`, `lemma`, `corollary`, `definition`, `example`, `remark`, `proof`.
- **Index:** `\index{term}` in the text; it appears at the end, sorted by the thesis language.
- **PDF/A:** set by `\DocumentMetadata{pdfstandard=a-2b}` on the first line of `thesis.tex`.
  Delete that line if you don't need PDF/A.
- **Fonts:** Libertinus for the text and maths, Source Code Pro for code, and Technika
  for headings if `fonts/Technika-*.ttf` exist (download them via INFOREK). Without
  Technika, headings use Libertinus Sans.
