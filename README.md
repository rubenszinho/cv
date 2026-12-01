# CV

Samuel Rubens' CV in English and Portuguese, one page each, in LaTeX
([moderncv](https://ctan.org/pkg/moderncv)).

| | Source | PDF |
|---|---|---|
| English | `en/samuel-rubens-resume.tex` | [samuel-rubens-resume.pdf](https://github.com/rubenszinho/cv/releases/latest/download/samuel-rubens-resume.pdf) |
| Português | `pt/samuel-rubens-curriculo.tex` | [samuel-rubens-curriculo.pdf](https://github.com/rubenszinho/cv/releases/latest/download/samuel-rubens-curriculo.pdf) |

The shared look (margins, colours, section titles) is `shared/style.tex`.

## Build

```sh
make         # both PDFs (needs pdflatex with moderncv, e.g. texlive-full)
make check   # fails if either is longer than one page
```

Every push to `main` builds both, checks they fit one page and republishes
them as the `latest` release, so the links above always point at the current
version. Change both languages together.
