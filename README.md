# RustySalamander-7Zip

7-Zip archives: a plugin for [RustySalamander](https://github.com/nocturneop15/RustySalamander). Opens zip, 7z, rar, tar, gz, iso, cab and other archives as folders, through 7-Zip's library (7z.dll); 7z, zip, tar and wim archives can also be changed.

## Install

In RustySalamander 0.9.23-beta or later: Settings → Plugins, select **7-Zip archives**, **Install**. The program's update check offers newer releases.

By hand: close RustySalamander and unzip `7zip-<version>-api<interface>.zip` from a release into the `plugins` folder next to `rustysalamander.exe` (it holds the folder `7zip`).

## Build

Builds run on Windows 10/11, 64-bit. You need:

1. **Rust** through [rustup](https://rustup.rs), with the **GNU host**: install rustup with `rustup-init.exe --default-host x86_64-pc-windows-gnu`, or after installing run `rustup set default-host x86_64-pc-windows-gnu`. `rust-toolchain.toml` then picks the stable toolchain and the `x86_64-pc-windows-gnu` target on its own.
2. **MinGW-w64** (the GNU target's linker and C compiler): [WinLibs](https://winlibs.com), `winget install BrechtSanders.WinLibs.POSIX.UCRT`. `env.ps1` puts the WinLibs that winget installed on PATH; any other MinGW-w64 gcc already on PATH works too (the automatic build uses MSYS2's UCRT64 one).
3. **An internet connection** for the first build: Cargo fetches the dependencies, including RustySalamander's shared crates from [its repository](https://github.com/nocturneop15/RustySalamander) at the tag `v0.9.23-beta`. No copy of RustySalamander is needed next to this folder.

For `7z.dll`, `package.ps1` also needs **`mingw32-make`**, which WinLibs includes. It builds the library once from the 7-Zip source in `third_party` (a few minutes) and reuses it after that; the tests that open archives use it too, so run `.\package.ps1` before `cargo test` to have them all run.

```powershell
git clone https://github.com/nocturneop15/RustySalamander-7Zip
cd RustySalamander-7Zip
. .\env.ps1          # MinGW on PATH; temporary files into target\tmp
cargo test          # build and run the tests
.\package.ps1        # release build → target\release\dist: the plugin folder and its release zip
```

**Automatic build:** GitHub Actions (`.github/workflows/build.yml`) builds, tests and packages every push and pull request the same way; the release zip is kept with each run under **Artifacts**.

**A newer RustySalamander:** to build against a later release of the program's crates, change the tag `v0.9.23-beta` everywhere in `Cargo.toml` (also in the `epaint` patch, where there is one) and run `cargo update`.

Releases are tagged `7zip-v<version>`, with the zip `7zip-<version>-api<interface>.zip` attached; the changes are in [CHANGELOG.md](CHANGELOG.md).

`third_party/7zip-26.05` is the 7-Zip 26.05 source, unmodified, from which `package.ps1` builds `7z.dll`. 7-Zip Copyright (C) 1999-2026 Igor Pavlov: mostly GNU LGPL 2.1 or later, the RAR decompression code with the unRAR license restriction; see `third_party/7zip-26.05/DOC/License.txt` and `unRarLicense.txt`, which go next to `7z.dll`.

## License

GNU General Public License, version 2 or (at your option) any later version. See [LICENSE](LICENSE).
