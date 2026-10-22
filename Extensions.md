An extension package adds actions, event hooks, themes, sort orders, filters,
picture formats, locations or syntax highlighting to XeFM without touching
your `config.py`. It installs, disables and uninstalls as one unit.

Extensions run inside XeFM with your permissions, and there is no sandbox.
Install only packages you trust.

> The extension API is a **Preview** (API version 0), so the format may still
> change. Each package's manifest states the XeFM version it needs
> (`min_xefm`).

## Official extensions

Kept by the XeFM project in
[crftwr/xefm-extensions](https://github.com/crftwr/xefm-extensions). They use
the same public API as anyone else's, so they are also examples to copy.

| Extension | What it does | Needs | Install |
|---|---|---|---|
| [Compute Hash](https://github.com/crftwr/xefm-extensions/tree/main/compute-hash) | MD5, SHA-1, SHA-256, SHA-512 or BLAKE2b digests of the selected files, computed in the background and shown in `sha256sum` form, ready to copy. Works on SSH, S3 and inside archives. | XeFM 1.9.0 | `xefm ext install github:crftwr/xefm-extensions/compute-hash` |

## Community extensions

None are listed yet. If you have written one, see
[Adding yours to this page](#adding-yours-to-this-page) below.

| Extension | Author | What it does | Install |
|---|---|---|---|
| | | | |

## Installing

With the `xefm` command (pip, pipx, uv or Homebrew formula installs):

```bash
xefm ext install github:<owner>/<repo>                # a repository that is one package
xefm ext install github:<owner>/<repo>/<folder>       # one package of several in a repository
xefm ext install github:<owner>/<repo>/<folder>@<tag> # pin a release
xefm ext list                                         # what is installed, and whether it loads
```

The macOS and Windows desktop apps have no `xefm` command. Download and
extract the package, put the cursor on its folder, and choose
**Tools ▸ Advanced ▸ Install Extension…**. The
[xefm-extensions README](https://github.com/crftwr/xefm-extensions#in-the-desktop-app-macos-windows)
walks through it step by step.

After installing, run **Tools ▸ Reload Configuration** or restart XeFM.
**Tools ▸ Advanced ▸ Extensions…** shows which packages loaded, and why any
did not.

Full reference: [Extension Packages](https://crftwr.github.io/xefm/doc/EXTENSIONS_FEATURE.html).

## Writing your own

- [Extension Packages](https://crftwr.github.io/xefm/doc/EXTENSIONS_FEATURE.html):
  the manifest, what a package can contribute, settings, `xefm ext check`.
- [Customization](https://crftwr.github.io/xefm/doc/CUSTOMIZATION_FEATURE.html):
  the Preview API that extensions and `config.py` share.
- [The XeFM Skill for AI Agents](https://crftwr.github.io/xefm/doc/AGENT_SKILL_FEATURE.html):
  lets an AI coding agent write and check a package for you.
- [crftwr/xefm-extensions](https://github.com/crftwr/xefm-extensions): working
  packages, with tests, to start from.

## Adding yours to this page

Post your extension in the
[Show and tell](https://github.com/crftwr/xefm/discussions/categories/show-and-tell)
discussion category with:

- a link to the repository (it must contain an `xefm-extension.toml`),
- a one-line description of what it does,
- the install source, such as `github:you/your-extension`.

It will be added to the community table. Listing a package here is not a
review of its code.