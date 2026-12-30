# Branchfinch on macOS and Linux

Run these commands from the checkout root. Install Git 2.40 or newer and
[Blood 0.0.28](https://github.com/anomalyco/blood/releases/tag/v0.0.28).
Choose the archive for your CPU, check its SHA-256 against the release's
`SHA256SUMS.txt`, and keep `blood` beside its extracted `std-store` directory
when adding it to your PATH.

## macOS

Use Apple silicon, macOS 15 or later and Xcode Command Line Tools 16.3 or
later. Make sure Git is accessible to apps launched from Finder. Installing
the Command Line Tools provides `/usr/bin/git`.

```sh
blood pkg fetch
sh packaging/macos/build.sh
open .blood/dist/Branchfinch.app
open -n .blood/dist/Branchfinch.app --args --pick
open -n .blood/dist/Branchfinch.app --args "$HOME/src/my repo"
```

You can copy the bundle to Applications. The build uses a local ad hoc
signature. Distribution with Developer ID signing and notarization is a
separate step. Use Command for the shortcuts listed as Ctrl on Windows.

## Linux

The UI requires Wayland or X11, a Vulkan driver, Clang 19 or newer and
wgpu-native v29. Install the development headers **before building**.
Blood can otherwise compile a headless stub that cannot open a window.
On Ubuntu 24.04 x86-64 with an x86-64-v3 CPU, install the following packages
and the [wgpu-native release](https://github.com/gfx-rs/wgpu-native/releases/tag/v29.0.1.1).
The commands install the shared library and headers system-wide under
`/usr/local`. For a custom prefix, see the
[Blood UI guide](https://github.com/anomalyco/blood/blob/v0.0.28/pkg/ui/README.md).

```sh
sudo apt-get update
sudo apt-get install git clang-19 lld-19 curl unzip libwayland-dev libxcb1-dev \
  libxcb-randr0-dev libxkbcommon-dev libfreetype-dev libharfbuzz-dev \
  libfontconfig-dev fonts-dejavu-core mesa-vulkan-drivers desktop-file-utils
(
  set -eu
  tmp=$(mktemp -d)
  cd "$tmp"
  curl -fsSL https://github.com/gfx-rs/wgpu-native/releases/download/v29.0.1.1/wgpu-linux-x86_64-release.zip -o wgpu.zip
  echo '95a4d90c071005a98d03eab348beaa6b07e16eb00d1dcdb9f8348f75eb97ec5a  wgpu.zip' | sha256sum -c -
  unzip -q wgpu.zip
  sudo install -Dm644 -t /usr/local/include/webgpu include/webgpu/*.h
  sudo install -m755 lib/libwgpu_native.so /usr/local/lib/
  sudo ldconfig
)
export PATH="/usr/lib/llvm-19/bin:$PATH"
export BLOOD_CC=/usr/bin/clang-19
blood pkg fetch
blood build branchfinch.main -o branchfinch
./branchfinch --pick
sh packaging/linux/install.sh ./branchfinch
```

The installer copies the binary to `~/.local/bin/branchfinch` and installs
the launcher and icon under `$XDG_DATA_HOME` (default `~/.local/share`).
Use the launcher's **Open a folder** action or pass a path directly with
`~/.local/bin/branchfinch "$HOME/src/my repo"`.

## Startup and recent repositories

Without arguments the app opens the current repository, then falls back to
the last repository or the home folder picker. `--pick` always starts in
the picker. Up at the filesystem root stays at `/` on macOS and Linux.

Branchfinch saves up to eight paths in `branchfinch/recent.txt` under
the following locations.

| Platform | Base directory |
| --- | --- |
| macOS | `~/Library/Application Support` |
| Linux | `$XDG_STATE_HOME` or `~/.local/state` |
| Windows | `%APPDATA%` with the standard Windows config fallback |

On first use, Branchfinch copies entries from a sibling
`bloodline/recent.txt` if present. It leaves that file intact and respects
an existing Branchfinch list, including an empty one.

## Verification

Run `blood check` and `blood test *_tests.blood` on either platform.
The [desktop workflow](../.github/workflows/desktop.yml) builds both targets,
verifies the Mac bundle signature and runs these additional Linux checks.

```sh
sh packaging/linux/test.sh ./branchfinch
./branchfinch --pick --headless-render /tmp/branchfinch-picker.png --frames 1
```

The initial Windows verification covered Blood tests, LLVM IR generation
for both targets and a simulated Linux install with Git Bash. Native linking,
the signed bundle and graphical sessions require verification on their
respective hosts. In a live window, check browsing, opening a repository
with spaces in its path, keyboard shortcuts and copying a commit ID.
