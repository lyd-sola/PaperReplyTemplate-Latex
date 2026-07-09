# PaperReplyTemplate-Latex

A LaTeX template for writing point-by-point responses to editors and reviewers.

该仓库提供一个审稿回复模板，适合撰写 editor / reviewer 的逐条回复。模板内置回复对象标题栏、总体意见框、逐条意见框、蓝色回复文本以及按回复对象分组的参考文献。

![Paper reply template preview](assets/readme-preview.png)

## Features

- Point-by-point response layout for editors and reviewers
- Separate response sections with `\ReplyTarget{...}`
- Boxed original comments and blue response text
- Per-section bibliography based on `biblatex` refsections
- Manual reference list support when BibTeX is not convenient
- XeLaTeX-first workflow with a pdfLaTeX fallback

## Requirements

- A TeX distribution such as TeX Live or MiKTeX
- XeLaTeX, recommended for Chinese text and system fonts
- Biber
- Common LaTeX packages including `ctex`, `biblatex`, `biblatex-ieee`, `geometry`, `xcolor`, `tabularx`, `xparse`, `needspace`, and `enumitem`

The template supports both XeLaTeX and pdfLaTeX. XeLaTeX is the default and is recommended when the response contains Chinese text. The pdfLaTeX path is mainly for English-only workflows or systems that require pdfLaTeX.

## Quick Start

Edit [PaperReplyTemplate.tex](PaperReplyTemplate.tex), then run:

macOS / Linux:

```bash
./scripts/build-xelatex.sh
```

Windows:

```bat
scripts\build-xelatex.bat
```

The generated file is `PaperReplyTemplate.pdf`.

To compile with pdfLaTeX:

macOS / Linux:

```bash
./scripts/build-pdflatex.sh
```

Windows:

```bat
scripts\build-pdflatex.bat
```

Both scripts run the required bibliography build sequence:

```text
LaTeX engine -> biber -> LaTeX engine -> LaTeX engine
```

To compile another main file, pass the file name without `.tex`:

macOS / Linux:

```bash
./scripts/build-xelatex.sh MyReply
./scripts/build-pdflatex.sh MyReply
```

Windows:

```bat
scripts\build-xelatex.bat MyReply
scripts\build-pdflatex.bat MyReply
```

## Template Usage

The main example is [PaperReplyTemplate.tex](PaperReplyTemplate.tex). In most cases, you only need to replace the title, paper information, comments, replies, and references.

Common commands:

```tex
\PaperDeta{Paper title}{Manuscript number}

\ReplyTarget{Editor}
\OverallComment{Overall comment from the editor or reviewer.}

\CommentBox{Comment 1:}{Original reviewer comment.}
\bluetext{Your response text.}

\printsubbib
```

Use `\ReplyTarget{Reviewer 1}` or `\ReplyTarget{Reviewer 2}` to start a new reviewer section. Each target starts a new `biblatex` refsection, so `\printsubbib` prints only the references cited in the current response section.

## References

Put BibTeX entries in [ref.bib](ref.bib), then cite them in replies:

```tex
\bluetext{We added related work \cite{torres2002interior}.}
\printsubbib
```

If you need to write references manually, use the custom `reference` environment:

```tex
\begin{reference}
  \item \label{my-reference} Author, ``Title,'' Journal, year.
\end{reference}
```

You can refer to a manual reference with `\ref{my-reference}`.

## File Structure

```text
.
├── PaperReplyTemplate.tex      # Main example document
├── ReviewResponse.cls          # Custom response template class
├── assets/
│   └── readme-preview.png      # README preview image
├── ref.bib                     # Bibliography database
├── scripts/
│   ├── build-xelatex.bat       # Windows XeLaTeX + Biber build script
│   ├── build-xelatex.sh        # XeLaTeX + Biber build script
│   ├── build-pdflatex.bat      # Windows pdfLaTeX + Biber build script
│   └── build-pdflatex.sh       # pdfLaTeX + Biber build script
└── README.md
```

## Customization

- Edit page margins and box widths in [ReviewResponse.cls](ReviewResponse.cls).
- Edit the paper title with `\title{...}` in [PaperReplyTemplate.tex](PaperReplyTemplate.tex).
- Edit paper metadata with `\PaperDeta{...}{...}`.
- Use `\bluetext{...}` for blue response paragraphs.
- Use `\CommentBox{...}{...}` for reviewer/editor comments.

## Notes

- `\printsubbib` should be placed after the citations that belong to the current editor or reviewer section.
- The class automatically starts a new page between reply targets after the first `\ReplyTarget`.
- The sample document loads common math, table, figure, hyperlink, and cross-reference packages; remove unused packages if your journal workflow requires a minimal preamble.
