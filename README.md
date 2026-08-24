# cherry-exhibition

[cherrybomb.dev/t/](https://cherrybomb.dev/t/) — every official
[Cherry](https://github.com/holsee/cherry) theme wearing the same site.

One content tree (the Juno Vale demo: pages, blog, portfolio, print-ready
CV, search on) is built once per theme into `t/<theme>/`, each leg passing
`cherry check --strict`. Routes are identical across legs, so you can swap
theme mid-page and stay where you were. The hub at `/t/` is a static gallery
of light/dark cards captured by cherry's theme QA harness.

## Build

```sh
CHERRY_SRC=path/to/cherry ./build.sh   # drives a cherry checkout via mix
CHERRY=cherry ./build.sh               # or any cherry binary >= 0.6.0
```

`dist/` gets the hub plus one tree per theme. `python3 serve.py` previews
it locally.

## Deploy

This repo has no deployment of its own. cherrybomb.dev's
[Deploy to GitHub Pages](https://github.com/holsee/cherry/blob/main/.github/workflows/pages.yml)
workflow checks this repo out, runs `build.sh` against its own cherry
working tree, and copies `dist/` under `_site/t/` of the same Pages
deployment. Push to `main` here, then let the next cherry deploy (a merge
to cherry's `main`, or a manual run of that workflow) publish it.
