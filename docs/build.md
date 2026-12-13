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
