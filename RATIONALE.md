# Why these notes are structured the way they are

Not part of the notes; the `justfile` lists the chapters. `AS.md` holds the title page and the *About this* preface.

## Design decisions

### Citation

IEEE style (`ieee.csl`, set in the `justfile`), narrative when citing an important, well-known author: the name is part of the sentence, "Ogata [1] shows…". In pandoc, write the name yourself and cite in brackets: `Ogata [@ogata2002modern]`, `Lay et al. [@lay2015linear]`. A bare `@key` renders as just "[1]". Keys are in `references.bib`.

### Style and layout

- **Plain statements.** Every rhetorical device must carry content a student needs. Out: punchlines, contrasts against a view nobody holds, signposts that only delay the point. In: a question a student would ask, answered at once; a framing sentence that states the idea first; a contrast that corrects a real misconception. Examples in `CLAUDE.md`.
- **One formula per line**, as a guideline: separate formulas stacked and aligned at the equals sign (`aligned`). A condition, a short implication or a list of short values stays on its formula's line.
- **Boxes** (`preamble.tex`, the same as in lns), told apart in black and white by their frames:
  - `example` moss green, full frame: a worked example. Title "Example - …".
  - `sidenote` violet, thin left bar, light fill, no title band: what can be skipped. Title "Side note - …".
  - `keyidea` crimson, full frame, white on a dark title band: the few results to remember after the exam. The title is the claim; the box gives it in words and a formula, with no derivation. Never split over two pages. Usually at most two per chapter. Now: the initial state picks the modes (07).
  - `bench` teal, thick left bar: the concept on real instruments (generator, oscilloscope). Title "On the bench - …". Now: testing linearity (00).
  - `prerequisites` ochre, lines above and below: what a chapter needs from earlier ones. Not used yet.
- **Figures.** TikZ figures live in `tikz/`.
- **Page breaks** (`preamble.tex`): no one or two lines of a paragraph, list or box alone at a page edge; empty space at the bottom is preferred. A display stays with the sentence before it; a table is never split, so it must fit on one page. In rows of images write `\\*[3pt]`, not `\\[3pt]`.
- **Title page** (`titlepage.tex`, whole book only): title, subtitle (the topics) and author from `AS.md`, a figure of the subject (phase portrait of a damped oscillator), the build date as the draft's version, the repository. Crimson; lns has the same page in teal with Fourier partial sums.

## Relation to lns

The sister course on signals, [lns](https://github.com/samo4/lns), follows Mihelič, *Signali*. Students take both, so each topic has one home:

| Topic | Home | In the other notes |
|---|---|---|
| classes of systems, modelling, state space, stability, feedback | here | not needed |
| impulse response, convolution as a system's output, transfer function $G(s)$, Laplace and Z | here | stated in a sentence where used |
| why exponentials pass through every LTI system | lns 02 | here, 05 states it |
| convolution of two signals and its spectrum | lns 06 | used here |
| frequency response acting on a spectrum | lns | here, 05: one paragraph |
| random inputs, noise through a system | lns 07 and 08 | here: one example |
| sampling, spectra of sampled signals, quantization, DFT | lns 09 | here, 07: difference equations, discretization |

- A symbol means the same in both, or the difference is said: $u \to y$ and $h$ agree; $x$ is the state here, a random signal in lns 07; the transfer function is $G$ here, $H$ in lns; convolution is $\int h(t - \tau)\,u(\tau)\,d\tau$ here, $\int f(t)\,g(\tau - t)\,dt$ in lns.
