# Notes for Claude

Lecture notes *Systems are matrices*, for the course *Analiza sistemov* (analysis of linear systems), written in pandoc Markdown and built with `just as` (all chapters, into `AS.pdf`) or `just ch FILE` (one chapter). The chapters are listed in the `justfile`; `AS.md` holds the title page and the *About this* preface.

- Read `RATIONALE.md` before changing the notes. Its *Design decisions* section holds the rules for citation, style and layout.
- Keep every note, decision and preference in this repository: rules for the notes go in `RATIONALE.md`, working instructions in this file. The user works on several computers, so do not use Claude's local memory directory.
- Style (`RATIONALE.md`, *Plain statements*). The test for every rhetorical device: does it carry content a student needs?
  - Remove punchlines and closing aphorisms ("Same geometry, different ruler.", "a statement about shape alone").
  - Remove contrasts against a view nobody holds ("looks like the result of a computation, but…", "More important than smoothness is…", "What X offers instead is…").
  - Remove signposts that only delay the point ("The price of … shows when…", "shows the division of labour most clearly", "The coefficients have a simple meaning.", "The interval matters.").
  - Keep a rhetorical question when it is a question a student would really ask, answered at once ("Why so many?", "Why negative frequencies at all, then?").
  - Keep a short framing sentence that states the idea before the details ("The idea is simple:", "Behind both cases is an orthogonal split.", "The weight changes what *close* means.").
  - Keep a contrast that corrects a misconception a student plausibly has ("not the approximation but what systems do to them", "more than an approximation").
  - Keep plain, vivid verbs ("pays off"); do not flatten the author's voice into neutral prose.
  - Do not rewrite the user's own sentences for style unless asked; propose instead.
- The sister course on signals, lns, is the home of Fourier analysis, correlation, random signals and sampling. Do not teach them here beyond what a sentence needs (`RATIONALE.md`, *Relation to lns*).
- After changing a chapter, rebuild it and check that it compiles.
- The build caches in `build/` (`justfile`, `preamble.tex`): latexmk's auxiliary files and every TikZ figure as a PDF, redrawn when its code changes. After changing a style in `preamble.tex` that figures use, run `just clean` before building. The first build after a clean takes several minutes; later ones seconds.
- On Windows, shell heredocs mangle backslashes. For scripted edits of LaTeX-heavy text, write the script to a file first, or use the Edit tool.
