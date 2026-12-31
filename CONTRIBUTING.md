# Contributing to zeta-index

New packages, version bumps, recipe fixes and dependency corrections are all welcome.

## The rules

1. **Always test your packages.** Build it, install it, run it.
2. **Packages must be init-agnostic.** Nothing may depend on a specific init.
3. **A new payload means two PRs:** one here, one in the repository that hosts the artifact.
4. **AI use is allowed, with review.** See the [AI policy](#ai-policy).

## What goes where

| Path | Content |
|---|---|
| `packages/<name>/package.lua` | The manifest Zeta reads to install the package |
| `packages/index.lua` | The generated index of every manifest |
| `recipes/<name>.recipe` | How the package is built from source |
| `recipes/build-<name>.sh` | Build script, for recipes with `build_system = "custom"` |

The tarballs themselves are not stored here. Pick the artifact repository that fits
(see the [README](README.md#repository-scheme) for URLs):

- **zeta-constructs**: open-source tarballs, usually built from a recipe
- **zeta-nemesis**: open-source `.pkg.tar.zst`
- **zeta-deliverance**: open-source `.deb`
- **zeta-providence**: proprietary software, any format

## Adding or updating a package

You need `zeta-makepkg`, from the toolchain:

```sh
zeta -Provide zeta-toolchain
```

The steps below are for a package built from source into `zeta-constructs`, with both
repositories cloned side by side and commands run from `zeta-index`.

### 1. Write the recipe

```lua
return {
  name         = "mypkg",
  version      = "1.0",
  summary      = "Short description",
  url          = "https://example.org/mypkg-1.0.tar.gz",
  sha256       = "<sha256 of the source archive>",
  deps         = { "glibc" },
  build_system = "meson",
  test         = "${DESTDIR}/usr/bin/mypkg --version | grep -q 1.0",
}
```

- `build_system` is one of `autotools`, `cmake`, `meson`, `make`, `cargo` or `custom`.
- `custom` also needs `build_script = "build-mypkg.sh"`. The script installs into `$DESTDIR`.
- Keep `recipes/` flat, with the recipe, its build script and its patches side by side.
  The toolchain resolves build scripts and `--follow` dependency recipes relative to that
  directory, so subfolders break it.
- List the real runtime dependencies, including libraries the binaries link against.
- Comment anything unusual: a disabled feature, a patch, an odd flag.

### 2. Build it

```sh
zeta-makepkg recipes/mypkg.recipe \
  --output ../zeta-constructs \
  --repo https://raw.githubusercontent.com/gretagen/zeta-constructs/refs/heads/main \
  --no-index
```

This runs the recipe's `test`, then writes the tarball and its `package.lua` to
`../zeta-constructs/packages/mypkg/`. Add `--follow` to build the dependencies first, or
`--force` to overwrite an existing tarball.

### 3. Update the index

```sh
mkdir -p packages/mypkg
cp ../zeta-constructs/packages/mypkg/package.lua packages/mypkg/
zeta-makepkg --index --output .
```

Do not edit `packages/index.lua` by hand. If it conflicts with `main`, merge and
regenerate it.

If the payload changes but upstream's version does not, add or raise the package
revision: `1.0` becomes `1.0-2`.

### Packages without a recipe

For a prebuilt payload, write `package.lua` by hand and use an existing package from the
same artifact repository as a model. Its `sha256` is the checksum of the hosted file, and
`test` must be a function, not a string as in recipes. Then regenerate the index as above.

## Testing

A build that succeeds is not a tested package. Before opening a PR:

- Write a `test` that checks something real, such as running the binary or checking its
  version. For a library, check the `.so` and `.pc` files.
- Install the package and use it.
- Check that the dependencies are complete, ideally on a system that does not already have
  them installed.
- For an update, compare the file list with the previous payload so nothing disappears
  by accident.

`zeta -Test` is offline and refuses manifests with a remote `url`. To use it, build a
throwaway copy with `--local-urls`:

```sh
zeta-makepkg recipes/mypkg.recipe --output /tmp/zeta-test --local-urls
ZETA_LOCAL_PACKAGES=/tmp/zeta-test/packages zeta -Test mypkg
```

Do not submit the manifest generated this way.

## Init-agnostic packages

- Do not require a particular init to be running.
- By default the toolchain strips systemd units from the build. D-Bus activation files
  are kept.
- If the package has a daemon, you can ship service definitions for several inits, but
  never enable them. The user decides what runs.
- Add service definitions in `post_install`, which runs after the cleanup. Use
  `clean_stage = false` only when there is no other way, and explain why in the recipe.

[`packages/bluez/package.lua`](packages/bluez/package.lua) is a good example: it ships
definitions for five inits and tests that none of them is enabled.

## Opening the pull requests

1. Open the PR with the payload in the artifact repository.
2. Open the PR here with the manifest, the regenerated index and the recipe if there is one.
3. Link the two together.

The artifact PR has to be merged first, otherwise the manifest points to a file that does
not exist yet. If your change does not touch the payload (a dependency fix, for example),
the PR here is enough.

Keep each PR to one package, or one group of packages that belong together. Use the package
and version as the title, for example `add mypkg 1.0` or `mypkg 1.0-2: ship the .pc file`.
In the description, say what changed and how you tested it.

## AI policy

You can use AI to contribute, as long as you review everything it produces before
submitting it.

- **If you submit it, you own it.** You must understand what the code does and be able to
  explain it if a reviewer asks.
- **No blind copy-paste.** Treat AI output as a draft: check the logic, the security and
  the licensing.
- **Never paste credentials or private data** into an AI tool.

A PR you cannot explain will be sent back for a rewrite or rejected.

More details in the [HaliadeSYS AI policy](https://github.com/gretagen/HaliadeSYS/wiki/AI-policy).
