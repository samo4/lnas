# Reference setup, same as lns: any crossref-style filters run BEFORE citeproc.
# The bibliography is declared here rather than in AS.md YAML so that standalone chapter builds
# (`just ch FILE`) get citations too. Cite in pandoc syntax, narrative form (see RATIONALE.md):
# `Ogata [@ogata2002modern]` -> "Ogata [1]".
# The CSL style is IEEE, vendored next to this file (same content as
# https://www.zotero.org/styles/ieee), so builds need no network.
csl := "ieee.csl"
# citeproc adds NO heading of its own, so the reference list would float untitled;
# reference-section-title gives it a level-1 heading (same level as the chapter titles).
refs_title := "References"

chapters := "00-introduction.md 01-modeling.md 02-linear-algebra.md 03-state-space.md 04-properties.md 05-transfer-functions.md 06-linearization.md 07-discrete.md 08-appendix-A.md 09-appendix-B.md 10-appendix-C.md 11-appendix-D-review.md"

pandoc_opts := "-s -H preamble.tex -V geometry:margin=1in --citeproc --bibliography=references.bib --csl=" + csl + " --metadata reference-section-title=" + refs_title

# pandoc writes the .tex into build/, and latexmk compiles it there, from the repository root (so
# tikz/ is found). build/ is kept between builds: latexmk reruns LaTeX only when the contents or
# references changed, and the figures are cached in build/figs (see preamble.tex). Same as lns.
latexmk := "latexmk -xelatex -shell-escape -silent -interaction=nonstopmode -halt-on-error -outdir=build"

default: as

as:
    mkdir -p build/figs
    pandoc AS.md {{chapters}} -o build/AS.tex --toc {{pandoc_opts}} -H titlepage.tex
    {{latexmk}} build/AS.tex
    cp build/AS.pdf AS.pdf

# Standalone build of any single file: `just ch 04-properties.md` -> 04-properties.pdf
ch file:
    mkdir -p build/figs
    pandoc {{file}} -o build/{{file_stem(file)}}.tex {{pandoc_opts}}
    {{latexmk}} build/{{file_stem(file)}}.tex
    cp build/{{file_stem(file)}}.pdf {{file_stem(file)}}.pdf

# Delete the build directory with the figure cache, e.g. after changing a style in preamble.tex.
clean:
    rm -rf build
