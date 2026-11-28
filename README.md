# Resume

Source is `Phaedrus_Leeds_*_CV.tex`. Build with `make_resume.sh`, which runs
`pdflatex` on the `.tex` file and then renames both the `.tex` and `.pdf` to
embed today's date.

## Compiling

```
bash make_resume.sh
```

## Installing dependencies

### Fedora

```
bash install_deps.sh
```

### NixOS / Nix (no system package manager like dnf)

There's no Nix equivalent of `install_deps.sh` yet, so install TeX Live
ad hoc via `nix-shell` and run the build inside it:

```
nix-shell -p texlive.combined.scheme-full --run "bash make_resume.sh"
```

This pulls the full TeX Live package set (`texlive.combined.scheme-full`),
which is a large download the first time but works reliably. A smaller
`texlive.combined.scheme-*` tier, or an explicit list of the individual
packages this document actually needs (geometry, enumitem, cm-super,
metafont), would compile faster if that's worth pinning down later.
