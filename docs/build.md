# Build and install

CMake 3.16 or later and a C/C++ compiler. CMake downloads the VSCP sources
at configure time (see `cmake/dependencies.cmake`), so the first configure
needs network access.

```bash
git clone https://github.com/grodansparadis/vscpl1drv-can232.git
cd vscpl1drv-can232
cmake -B build -S . -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel
sudo cmake --install build
```

Packages: `cd build && cpack` makes DEB, RPM and TGZ on Linux, an NSIS
installer and ZIP on Windows and a TGZ on macOS. Every push builds them in
GitHub Actions for Linux x64, Windows x64, macOS and Raspberry Pi (32 and 64
bit); download them from a successful run.

See `CMAKE_BUILD.md`, `CMAKE_WINDOWS.md` and `CMAKE_MACOS.md` in the
repository for details. Versions are `YYYY.MM.patch`.

## Install with apt

Released packages (`vscpl1drv-can232`) are served by the signed VSCP apt repository
[apt.vscp.org](https://apt.vscp.org), for Debian and Raspberry Pi OS (bullseye, bookworm and trixie) and Ubuntu (jammy and noble).
Add the repository once:

```bash
curl -fsSL https://apt.vscp.org/vscp-archive-keyring.gpg \
  | sudo tee /usr/share/keyrings/vscp-archive-keyring.gpg >/dev/null
. /etc/os-release
echo "deb [signed-by=/usr/share/keyrings/vscp-archive-keyring.gpg] https://apt.vscp.org/ $VERSION_CODENAME main" \
  | sudo tee /etc/apt/sources.list.d/vscp.list
sudo apt update
```

then install with

```bash
sudo apt install vscpl1drv-can232
```

and `sudo apt upgrade` brings new releases. Not every release is built for
every distribution and architecture: if apt does not find the package or the
newest version, take it from the
[releases page](https://github.com/grodansparadis/vscpl1drv-can232/releases). See the
[VSCP apt repository](https://github.com/grodansparadis/vscp/wiki/VSCP-apt-repository) wiki page for more.
