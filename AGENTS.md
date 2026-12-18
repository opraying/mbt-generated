# generated (`mbt-generated`)

Generated MoonBit FFI and platform binding artifacts for `opraying/mbt-*` repositories. There is no MoonBit package on `main`. Each parent module stores its generated tree on an independent orphan branch and mounts it at `generated/` as a shallow git submodule.

## Layout

| Path | Role |
| --- | --- |
| `README.md` | Branch-to-parent map and clone instructions (`main` only) |
| `LICENSE` | Apache-2.0 |
| `AGENTS.md` | Agent rules for this repository |
| Orphan branches (`objc2`, `jni`, `linux`, `js`, `win32`, `alchemy`, `effect`, `agent`, `effect-ui`, `playwright`) | Generated trees consumed as `generated/` submodules |

`main` holds only documentation and the license. Generated sources live on the orphan branches, not on `main`.

## Invariants

- **Do not hand-edit generated files.** Regenerate them from the parent repository's build tool (the generate recipe in that parent's `AGENTS.md`). Commit the tree on that module's orphan branch, then bump the submodule pointer in the parent.
- **One orphan branch per module.** Never merge orphan branches into `main` or into each other. Never force-push an orphan branch.
- **Keep `main` documentation-only.** Do not commit generated sources onto `main`. After adding or renaming a module branch, update the table in `README.md` on `main`.
- **No machine-local paths or credentials.** Keep host-specific SDK paths and secrets out of this repository.

## Forced Recipes

| # | Situation | Command (from the relevant repo) | Forbidden substitutes |
| --- | --- | --- | --- |
| R1 | Inspect the branch map | Read `README.md` on `main` | editing an orphan branch only to document a module |
| R2 | Refresh one module's generated tree | In the parent repo, run its generate recipe, commit inside `generated/`, and bump the submodule pointer in the parent | hand-editing files on the orphan branch; committing generated sources into the parent tree outside the submodule |
| R3 | Clone a parent with its generated submodule | `git clone --recurse-submodules --shallow-submodules git@github.com:opraying/mbt-<name>.git` | cloning this repo and copying files into a parent by hand |
| R4 | Add a new module branch | Create a new orphan branch named after the module, commit the generated tree, and add a row to `README.md` on `main` | committing generated files onto `main` |

## Workspace & Temporary Files

- This repository is documentation-only on `main` (no builds, no `moon check`); regenerate and build in the parent `mbt-*` repository under the shared core workspace.
- Parent-repo agents follow the unified cleanup contract: ephemeral workspaces (`<task>-<MMDD>`) deleted at task end (`mbt-workspace ws gc --clean` backstop, `core`/`proofs/` exempt), proof-only retention under `scratchpad/proofs/<MMDD>-<task>/` (≤20 files, ≤100 MB), and a `Cleanup:` line in the final reply. See `mbt-platforms/AGENTS_TEMPLATE.md`.

## Guardrails

- Parents mount this repository at `generated/` with `url = ../mbt-generated.git` and `shallow = true`.
- This repository has no `moon.mod` and no package scripts on `main`; do not run `moon check` here.
