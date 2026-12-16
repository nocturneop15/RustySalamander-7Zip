# RustySalamander-7Zip

7-Zip archives: a plugin for [RustySalamander](https://github.com/nocturneop15/RustySalamander). Opens zip, 7z, rar, tar, gz, iso, cab and other archives as folders, through 7-Zip's library (7z.dll); 7z, zip, tar and wim archives can also be changed.

## Install

In RustySalamander 0.9.23-beta or later: Settings → Plugins, select **7-Zip archives**, **Install**. The program's update check offers newer releases.

By hand: close RustySalamander and unzip `7zip-<version>-api<interface>.zip` from a release into the `plugins` folder next to `rustysalamander.exe` (it holds the folder `7zip`).

## Build

Windows, the GNU Rust toolchain and WinLibs MinGW-w64 (as RustySalamander; `rust-toolchain.toml` picks the target). The program's shared crates (`sal-plugin-api`) come from the RustySalamander repository, at the release tag named in `Cargo.toml`.

```powershell
. .\env.ps1
cargo test
.\package.ps1        # target\release\dist: the plugin folder and its release zip
```

Releases are tagged `7zip-v<version>`, with the zip `7zip-<version>-api<interface>.zip` attached; the changes are in [CHANGELOG.md](CHANGELOG.md).

`third_party/7zip-26.05` is the 7-Zip 26.05 source, unmodified, from which `package.ps1` builds `7z.dll`. 7-Zip Copyright (C) 1999-2026 Igor Pavlov: mostly GNU LGPL 2.1 or later, the RAR decompression code with the unRAR license restriction; see `third_party/7zip-26.05/DOC/License.txt` and `unRarLicense.txt`, which go next to `7z.dll`.

## License

GNU General Public License, version 2 or (at your option) any later version. See [LICENSE](LICENSE).
