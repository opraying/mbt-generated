# mbt-generated

Generated MoonBit FFI and platform binding artifacts for `opraying/mbt-*` repositories.

Each module stores its generated tree on an **independent orphan branch** (one branch per module) and mounts it at `generated/` as a shallow git submodule:

| Branch | Parent Repository | Mount Path |
| --- | --- | --- |
| `objc2` | `opraying/mbt-objc2` | `generated/` |
| `jni` | `opraying/mbt-jni` | `generated/` |
| `linux` | `opraying/mbt-linux` | `generated/` |
| `js` | `opraying/mbt-js` | `generated/` |
| `win32` | `opraying/mbt-win32` | `generated/` |

## Cloning a parent repo

```bash
git clone --recurse-submodules --shallow-submodules git@github.com:opraying/mbt-objc2.git
```

Do not edit files in this repository directly; regenerate them from the parent repository's build tool and commit the updated submodule pointer.
