# intro-to-lean

Machine-checked proofs in Lean 4, written while learning the language, its logic and Mathlib.

## Layout

| Path                  | Contents                                                      |
| --------------------- | ------------------------------------------------------------- |
| `IntroToLean/`        | The `IntroToLean` library; `IntroToLean.lean` is its root     |
| `Playground/`         | Scratch experiments, where unfinished proofs are fine         |
| `lakefile.toml`       | Lake libraries; only `IntroToLean` is a default target        |
| `lean-toolchain`      | Pinned Lean compiler version                                  |

## Usage

The flake provides `elan`, `git` and `curl`; the Lean compiler itself is pinned
by `lean-toolchain` and fetched by elan on first use.

```sh
nix develop                            # or let direnv load it via .envrc
lake build                             # build IntroToLean
lake build Playground                  # build every file in Playground/
lake env lean Playground/Basics.lean   # check a single file
```

A new module under `IntroToLean/` needs an `import IntroToLean.<Name>` line in
`IntroToLean.lean` to be part of the default build. Files in `Playground/` are picked
up automatically.

Once Mathlib is a dependency, run `lake exe cache get` before the first build:
it fetches prebuilt Mathlib oleans, but only for the exact compiler in
`lean-toolchain`.

## Editing

Start the editor from the dev shell so it can find `lake`, then open any `.lean`
file. The Lean language server shows the goal and messages in the InfoView.
`Playground/Basics.lean` is a starting point.

After changing an imported file or `lean-toolchain`, restart the Lean server for
the files that are already open.

## NixOS notes

nixpkgs' `elan` patches each toolchain it downloads so the binaries run on
NixOS. Those patches point at Nix store paths that garbage collection can
remove; if a toolchain stops running after `nix-collect-garbage`, reinstall it
with `elan toolchain uninstall <toolchain>` and let elan fetch it again.
