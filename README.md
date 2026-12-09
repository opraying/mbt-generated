# mbt-generated

Release notes are in [`CHANGELOG.md`](CHANGELOG.md). Agent rules are in [`AGENTS.md`](AGENTS.md).

Generated MoonBit FFI and platform binding artifacts for `opraying/mbt-*` repositories. There is no MoonBit package on `main`.

Each module stores its generated tree on an **independent orphan branch** (one branch per module) and mounts it at `generated/` as a shallow git submodule.

## Example

Parents depend on this repository as a submodule, not as a MoonBit package. Clone a parent with its generated tree:

```bash
git clone --recurse-submodules --shallow-submodules git@github.com:opraying/mbt-objc2.git
```

The parent records the branch in `.gitmodules`:

```
[submodule "generated"]
	path = generated
	url = ../mbt-generated.git
	branch = objc2
	shallow = true
```

Do not edit files in this repository directly; regenerate them from the parent repository's build tool and commit the updated submodule pointer.

## Branches

| Branch | Parent Repository | Mount Path |
| --- | --- | --- |
| `objc2` | `opraying/mbt-objc2` | `generated/` |
| `jni` | `opraying/mbt-jni` | `generated/` |
| `linux` | `opraying/mbt-linux` | `generated/` |
| `js` | `opraying/mbt-js` | `generated/` |
| `win32` | `opraying/mbt-win32` | `generated/` |
| `alchemy` | `opraying/mbt-alchemy` | `generated/` |
| `effect` | `opraying/mbt-effect` | `generated/` |
| `agent` | `opraying/mbt-agent` | `generated/` |
| `effect-ui` | `opraying/mbt-effect-ui` | `generated/` |
| `playwright` | `opraying/mbt-playwright` | `generated/` |

## License

Apache-2.0. Copyright the opraying contributors.
