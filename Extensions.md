An extension package adds actions, event hooks, themes, sort orders, filters,
picture formats, locations or syntax highlighting to XeFM without touching
your `config.py`. It installs, disables and uninstalls as one unit.

Extensions run inside XeFM with your permissions, and there is no sandbox.
Install only packages you trust.

> Extensions use XeFM's API version 1 (XeFM 1.10.0 and later). Most of it is
> stable; the parts marked Preview may still change, and `xefm ext check`
> lists every Preview part a package uses. Each package's manifest states the
> XeFM version it needs (`min_xefm`).

## Official extensions

Kept by the XeFM project in
[crftwr/xefm-extensions](https://github.com/crftwr/xefm-extensions). They use
the same public API as anyone else's, so they are also examples to copy.

| Extension | What it does | Needs | Source |
|---|---|---|---|
| [Classic Blue](https://github.com/crftwr/xefm-extensions/tree/main/classic-blue) | A theme in the classic dual-pane look: blue background, cyan files, white folders, a yellow cursor cue. Colors only, so the terminal and the desktop app look the same. | XeFM 1.10.0 | `github:crftwr/xefm-extensions/classic-blue` |
| [Compute Hash](https://github.com/crftwr/xefm-extensions/tree/main/compute-hash) | MD5, SHA-1, SHA-256, SHA-512 or BLAKE2b digests of the selected files, computed in the background and shown in `sha256sum` form, ready to copy. Works on SSH, S3 and inside archives. | XeFM 1.10.0 | `github:crftwr/xefm-extensions/compute-hash` |
| [Git](https://github.com/crftwr/xefm-extensions/tree/main/git) | Shows each file's Git status before its name, lists a repository's changed files as one list, opens any revision as a read-only folder, and compares a file with its older versions in XeFM's diff viewer. Read-only: committing stays in your Git tool, which it can start for you. | XeFM 1.12.0, `git` | `github:crftwr/xefm-extensions/git` |
| [Images to PDF](https://github.com/crftwr/xefm-extensions/tree/main/images-to-pdf) | Combines the selected images into one PDF in the other pane's folder, one page per image, turned upright by their EXIF orientation. Pictures can come from SSH, S3 or an archive. | XeFM 1.10.0 | `github:crftwr/xefm-extensions/images-to-pdf` |
| [LAN Share](https://github.com/crftwr/xefm-extensions/tree/main/lan-share) | Shares the selected files on the local network, or receives files into the current folder: XeFM shows a link and a QR code, and a phone or any other device on the same network opens it in a browser, with nothing to install there. Videos play and seek in the browser, folders download as a ZIP, and files on SSH, S3 or inside archives are sent straight from where they are. A received file never replaces one already there. Sharing stops when the dialog closes. | XeFM 1.16.0 | `github:crftwr/xefm-extensions/lan-share` |
| [Line Count](https://github.com/crftwr/xefm-extensions/tree/main/line-count) | Lines, words and characters of the selected files — or of everything in a selected folder, skipping hidden ones — as a table, longest file first, with copyable totals. Works on SSH, S3 and inside archives. | XeFM 1.10.0 | `github:crftwr/xefm-extensions/line-count` |
| [Media Info](https://github.com/crftwr/xefm-extensions/tree/main/media-info) | What photos, songs and videos say about themselves — a photo's camera and exposure, a song's artist and length, a video's resolution and codecs — in File Details, as columns, and to sort by. Local files only. | XeFM 1.12.0 | `github:crftwr/xefm-extensions/media-info` |
| [S3 Share](https://github.com/crftwr/xefm-extensions/tree/main/s3-share) | Copies a time-limited HTTPS link (presigned URL) to an S3 object: 1 hour, 1 day or 7 days, signed with the AWS credentials XeFM uses. | XeFM 1.10.0 | `github:crftwr/xefm-extensions/s3-share` |
| [Size & Date Filters](https://github.com/crftwr/xefm-extensions/tree/main/size-date-filters) | Filter-dialog rows for files over 100 MB or 1 GB, modified today, or modified in the last 7 days. | XeFM 1.10.0 | `github:crftwr/xefm-extensions/size-date-filters` |
| [Unblock Files](https://github.com/crftwr/xefm-extensions/tree/main/unblock-files) | Removes the downloaded-from-the-internet mark (Mark of the Web) from the selected files, like Explorer's Unblock, after showing where they came from. | XeFM 1.10.0, Windows | `github:crftwr/xefm-extensions/unblock-files` |

## Community extensions

If you have written one, see
[Adding yours to this page](#adding-yours-to-this-page) below.

| Extension | Author | What it does | Source |
|---|---|---|---|
| [AutoCAD DCL Lexer](https://github.com/SinisterSoftware/xefm-dcl-lexer) | [@SinisterSoftware](https://github.com/SinisterSoftware) | Syntax highlighting for AutoCAD DCL (`.dcl`) files. | `github:SinisterSoftware/xefm-dcl-lexer` |
| [Box Drive](https://github.com/SinisterSoftware/xefm-box-drive) | [@SinisterSoftware](https://github.com/SinisterSoftware) | Turns the Box Drive item under the cursor, or the current folder, into its Box web URL, copies it and opens it in the browser; and goes to the local place for a Box URL or path on the clipboard. Needs Box Drive. Shared links, and items Box Drive's own database cannot resolve, go through the Box API, which needs a one-time setup: an OAuth 2.0 app of your own in the Box Developer Console (redirect URI `http://localhost:8080/callback`), its client ID and secret in `BOX_CLIENT_ID` / `BOX_CLIENT_SECRET` or `~/.xefm/box_config.json`, then `python ~\.xefm\extensions\box-drive\box_drive\box_api.py auth` once in a terminal. Windows only; its messages are in Japanese. | `github:SinisterSoftware/xefm-box-drive` |
| [Everything Search](https://github.com/SinisterSoftware/xefm-everything-search) | [@SinisterSoftware](https://github.com/SinisterSoftware) | Searches [Everything](https://www.voidtools.com/) from XeFM, in the current folder or across its whole index, and shows the results as a list in the pane; also runs Everything's filters and bookmarks, and saves searches as bookmarks of its own. Needs **Everything 1.5** running (1.4 is not supported) and a 64-bit Python; it talks to Everything through voidtools' SDK, whose DLL it bundles. Windows only. | `github:SinisterSoftware/xefm-everything-search` |
| [External Viewers](https://github.com/SinisterSoftware/xefm-external-viewer) | [@SinisterSoftware](https://github.com/SinisterSoftware) | Opens files in other programs instead of XeFM's viewer, on Enter and with its own view action. By default PDF and EPUB go to SumatraPDF, video and audio to mpv, and old Office files (`.xls`, `.doc`, `.ppt`) open read-only in Office; the rules are a setting (`ExternalViewerConfig.VIEWERS` in `config.py`). The programs are not installed with it (`sumatrapdf` and `mpv` are looked up on `PATH`), and a file whose program cannot be started goes on to XeFM's normal open. Files inside archives or on SSH are copied to a temporary folder first. Windows only. | `github:SinisterSoftware/xefm-external-viewer` |
| [Frecent Jump](https://github.com/SinisterSoftware/xefm-frecent-jump) | [@SinisterSoftware](https://github.com/SinisterSoftware) | Records the local folders you visit and jumps to one from a filter list, most frequent and recent first. Its messages are in Japanese. | `github:SinisterSoftware/xefm-frecent-jump` |
| [Images to PDF](https://github.com/SinisterSoftware/xefm-images-pdf) | [@SinisterSoftware](https://github.com/SinisterSoftware) | Converts the selected local images to one PDF in the other pane's folder, with a choice of paper size, orientation, pages per sheet and captions. Windows only; its messages are in Japanese. | `github:SinisterSoftware/xefm-images-pdf` |
| [iPhone Path](https://github.com/SinisterSoftware/xefm-iphone-path) | [@SinisterSoftware](https://github.com/SinisterSoftware) | Browses a connected iPhone read-only as `iphone://`, for an iPhone that shows in Explorer under This PC. Open it by typing the path in **Jump to Path**. Windows only; its messages are in Japanese. | `github:SinisterSoftware/xefm-iphone-path` |
| [Mail Archive](https://github.com/SinisterSoftware/xefm-mail-archive) | [@SinisterSoftware](https://github.com/SinisterSoftware) | Browses `.eml` and Outlook `.msg` files read-only as folders: headers, body and attachments. Open one with Enter, or by typing `eml://<absolute path>#` or `msg://<absolute path>#` in **Jump to Path**. Its messages are in Japanese. | `github:SinisterSoftware/xefm-mail-archive` |
| [PDF Tool](https://github.com/AWtnb/xefm-pdftool) | [@AWtnb](https://github.com/AWtnb) | Edits and transforms the selected local PDFs with [pikepdf](https://pikepdf.readthedocs.io/): merge, extract pages, split by ranges or in half, rotate, insert or replace pages from the other pane's PDF, make spreads, apply trim boxes or crop margins, and separate odd and even pages. Results go to the other pane's folder; the source PDFs are not changed. Installs pikepdf. Password-protected PDFs are not supported. | `github:AWtnb/xefm-pdftool` |
| [QuickLook](https://github.com/SinisterSoftware/xefm-quicklook) | [@SinisterSoftware](https://github.com/SinisterSoftware) | Previews the local file under the cursor in QuickLook, at the screen edge away from the active pane. Needs [QuickLook for Windows](https://github.com/QL-Win/QuickLook) with `quicklook.exe` on `PATH`. Windows only; its messages are in Japanese. | `github:SinisterSoftware/xefm-quicklook` |
| [Registry Path](https://github.com/SinisterSoftware/xefm-registry-path) | [@SinisterSoftware](https://github.com/SinisterSoftware) | Browses the Windows Registry read-only as `reg://` folders — keys as folders, values as files you can view — with type and data columns, and opens the current key in regedit. Open it by typing the path in **Jump to Path**. Windows only. | `github:SinisterSoftware/xefm-registry-path` |
| [SQLite Archive](https://github.com/SinisterSoftware/xefm-sqlite-archive) | [@SinisterSoftware](https://github.com/SinisterSoftware) | Browses a SQLite database read-only as a folder: `schema.sql`, and each table and view as a CSV of its first 2,000 rows. Open one with Enter (a `.db` file that is not SQLite opens as before), or by typing `sqlite://<absolute path>#` in **Jump to Path**. | `github:SinisterSoftware/xefm-sqlite-archive` |
| [Text Convert](https://github.com/SinisterSoftware/xefm-text-convert) | [@SinisterSoftware](https://github.com/SinisterSoftware) | Converts the selected local text files to another encoding or newline style, **overwriting the originals** after a confirmation. Needs `nkf` on `PATH`. Windows only; its messages are in Japanese. | `github:SinisterSoftware/xefm-text-convert` |
| [Vim Terminal Tab](https://github.com/SinisterSoftware/xefm-vim-tab) | [@SinisterSoftware](https://github.com/SinisterSoftware) | Opens local text files in one dedicated Vim tab of Windows Terminal, and hands other files to XeFM's editor. Needs Windows Terminal (`wt`), PowerShell, and a Vim with `+clientserver` on `PATH`. Windows only; its messages are in Japanese. | `github:SinisterSoftware/xefm-vim-tab` |
| [WebView Viewer](https://github.com/SinisterSoftware/xefm-webview-viewer) | [@SinisterSoftware](https://github.com/SinisterSoftware) | Opens the file under the cursor in a WebView2 window: HTML, SVG and PDF as they are, DWG and DXF **by loading them into the web page of a third party, cadxchange.net** (needs internet access; the URL is a setting). Needs the WebView2 runtime. Windows only; its messages are in Japanese. | `github:SinisterSoftware/xefm-webview-viewer` |

## Installing

Every extension has a source, such as `github:crftwr/xefm-extensions/compute-hash`
(the tables above list them).

**Inside XeFM** (the desktop app or the terminal app, XeFM 1.10.0 or later):
choose **Tools ▸ Advanced ▸ Install Extension…** and paste the source. XeFM
downloads and checks the package and lists everything it adds. Choose
**Install** (the dialog starts on Cancel), and XeFM reloads its configuration.
The field also takes an `https://` zip URL or a local path, and with the
cursor on a package folder or `.zip` it is already filled in.

**With the `xefm` command** (pip, pipx, uv or Homebrew formula installs):

```bash
xefm ext install github:<owner>/<repo>                # a repository that is one package
xefm ext install github:<owner>/<repo>/<folder>       # one package of several in a repository
xefm ext install github:<owner>/<repo>/<folder>@<tag> # pin a release
xefm ext list                                         # what is installed, and whether it loads
```

Then run **Tools ▸ Reload Configuration** or restart XeFM.

The same sources, `@<tag>` included, work in both. The desktop app and the
terminal app share `~/.xefm`, so a package installed either way is available
in both. **Tools ▸ Advanced ▸ Extensions…** shows which packages loaded, and
why any did not.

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