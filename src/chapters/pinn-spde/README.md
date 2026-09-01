# Bayesian PINNs with Explicit Loss Weights

This directory holds the sources of Chapter 5 "Bayesian physics-informed neural
networks with explicit loss weights". This chapter can be built as a standalone
article preprint.

    pdflatex preprint.tex
    bibtex preprint
    pdflatex preprint.tex
    pdflatex preprint.tex

The instructions above require a basic LaTeX installation with the packages
`amsmath`, `amssymb`, `color`, `fontenc`, `graphicx`, `hyperref`, `inputenc`,
`lmodern`, and `natbib` with the `plainnat` bibliography style. A typical way to
obtain these is by installing the TeX Live distribution with `scheme-basic`.

The source file `preprint.tex` can be either edited directly or regenerated from
`pinn-spde-article.lyx` as described in the root-level
[README.md](../../../README.md#editing-the-sources).
