# HCI slides: gov.gr usability study

LaTeX Beamer slides for our HCI project, with one `.tex` file per phase, built into a single PDF. The contents slide and the divider before each phase are made automatically.

## Build

You need a LaTeX distribution with XeLaTeX (MiKTeX, TeX Live or MacTeX). The font is included, so there is nothing else to install.

With GNU Make:

```
make          # builds out/main.pdf
make clean    # deletes out/, including the PDF
```

Without Make, create the `out` folder and run this twice:

```
xelatex -output-directory=out main.tex
```

On Overleaf, upload the whole folder and set the compiler to XeLaTeX.

## Add your phase

1. Create `phase1.tex`, `phase2.tex` or `phase4.tex` next to `main.tex`. It is picked up automatically.
2. Start with one `\section`, then add your frames:

   ```latex
   \section{Φάση 1: Ανάλυση της υπάρχουσας λειτουργίας}

   \begin{frame}{Slide title}
     \begin{itemize}
       \item Text
     \end{itemize}
     \includegraphics[width=0.5\textwidth]{my-image.png}
     \note{Speaker notes}
   \end{frame}
   ```

3. Put your images in `img/` and refer to them by file name only.

Section titles for the other phases:

- `Φάση 2: Δημιουργία ιδεών`
- `Φάση 4: Αξιολόγηση τελικού πρωτοτύπου`

`phase3.tex` has examples of tables, side-by-side screenshots and cropping.

## When porting existing slides

- Copy only the frames. Leave out `\documentclass`, `\usepackage`, `\usetheme`, `\begin{document}`, and any title or contents slide.
- Use exactly one `\section` per file. A second one adds an extra divider and highlights the wrong phase. Use `\subsection` instead.
- Don't edit `main.tex`, `fonts/`, the `Makefile` or another phase's file. If you need a package, tell the team first, because `main.tex` affects every phase.
- Don't rename or replace images you didn't add.
- Don't edit or commit `out/`. It is generated and ignored by git.

## Speaker notes

Notes are hidden by default. To show them, uncomment `\setbeameroption{show notes}` in `main.tex`, and comment it out again before you commit.
