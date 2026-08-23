# cherry-exhibition

[themes.cherrybomb.dev](https://themes.cherrybomb.dev) — every official
[Cherry](https://github.com/holsee/cherry) theme wearing the same site.

One content tree (the Juno Vale demo: pages, blog, portfolio, print-ready
CV, search on) is built once per theme into `t/<theme>/`, each leg passing
`cherry check --strict`. Routes are identical across legs, so you can swap
theme mid-page and stay where you were. The hub at `/` is a static gallery
of light/dark cards captured by cherry's theme QA harness.

## Build

```sh
CHERRY_SRC=path/to/cherry ./build.sh   # drives a cherry checkout via mix
CHERRY=cherry ./build.sh               # or any cherry binary >= 0.6.0
```

`dist/` gets the hub plus one tree per theme. Deployed to GitHub Pages by
`.github/workflows/pages.yml` on every push to main.
