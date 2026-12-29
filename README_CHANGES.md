# Changes in vscpl1drv-can232

Every change that goes into a release is listed here, newest release first.
Add each change under **Unreleased** when it is made. When a release is
tagged, rename **Unreleased** to the version and date, and start a new
**Unreleased** section above it.

## v1.1.7 - 2026-12-29

- CI: a release workflow (release.yml): pushing a version tag builds everything, checks the files and the Debian packages, publishes the GitHub release with this file's section as its notes, and starts the PDF manual. The build workflows build branches only; tags are built by the release

## v1.1.6 - 2026-12-29

- Packages: the Linux, Raspberry Pi and macOS packages include the man page (the CI builds install pandoc, which makes it)
- Man page: the VSCP daemon configuration example loads the driver from /var/lib/vscp/drivers/level1/vscpl1drv-can232.so, where the Linux packages install it

## v1.1.5 - 2026-12-29

- Packages: on Linux the driver is installed to /var/lib/vscp/drivers/level1 as vscpl1drv-can232.so (with its versioned names), where the VSCP daemon looks for Level I drivers and where the documentation's configuration example points; it was /usr/drivers/level1/libvscpl1drv-can232.so. The packages no longer hold the static library or the headers, and now hold README.md and LICENSE. The Linux TGZ holds the same tree as the packages

## v1.1.4 - 2026-12-29

- Packages: the Linux and Raspberry Pi packages are built in Debian bookworm (the Linux one was built on ubuntu-latest and needed glibc 2.42, so it installed nowhere), arm64 natively; their Depends are the C and C++ runtime the driver links with (found by dpkg-shlibdeps, named for the cross-built armhf package), not libvscp1
- vscp library b77097bc: VSCP event dates read from JSON and XML were one month late, and the legacy JSON key `vscpObId` is read
- Docs: install with apt from the VSCP apt repository, https://apt.vscp.org


## v1.1.3 - 2026-12-17

- Build against vscp master 895b7918f: the serial port is opened with O_NOCTTY, so unplugging the adapter no longer sends SIGHUP to the program that loaded the driver (it stopped the VSCP daemon)
- When the adapter was unplugged the driver spun for ever reading the port (a hung-up port reads 0, not -1) while holding its lock, so the program that loaded it (the VSCP daemon) could not stop
- CanalBlockingSend and CanalBlockingReceive on Linux and macOS (a timeout of 0 waits forever, CanalClose wakes a waiting caller), so the VSCP daemon no longer polls the driver
- Docs: on Linux the user that runs the VSCP daemon (vscp) must be in the dialout group, and how to add it

## v1.1.2 - 2026-12-15

- Fix the Linux open check: a closed port (fd -1) was taken as open, so the serial port was never opened
- Build against vscp master 6161b4765 (Comm::isOpen() fix)
- Build against the latest vscp master (d75d4f5c6)
- Fix the CI checksum step: readable SHA256SUMS files, bash 3.2 on macOS, and jobs that run in a subfolder
- Replace the third-party/vscp git submodule with CMake FetchContent (same pinned commit)
- Add scripts/download-artifacts.sh to download and verify the newest CI build artifacts
- CI writes a SHA256SUMS-<artifact> checksum file into every uploaded build artifact
- Fixed tests (991f1aa)
- Harden Codacy SARIF upload polling (beb9b66)
- Fix Codacy SARIF uploads for >20 runs (772e082)
- Use safe temporary Codacy SARIF files (11e6b13)
- Clean up temporary Codacy SARIF files (e88a638)
- Handle empty Codacy SARIF chunks (f4ea7e5)
- Split Codacy SARIF uploads into chunks (e20f9a8)
- Fix Codacy SARIF rewrite permissions (0743347)
- Restrict Windows CI workflow token permissions (2cbaf2f)
- Pin Windows CI runner to VS2022 image (9edabf9)
- Fix Windows CI CMake generator selection (ca6a777)
- Normalize Codacy SARIF runs before upload (a556824)
- Fix Codacy SARIF upload category conflict (712a0ce)
- Initial plan (0ccda0c)
- New version schema (42338f3)
- cpack(nsis): remove invalid PRODUCT_VERSION define (4f508b8)
- ci(nsis): simplify CPack NSIS config and always print NSIS log (77e696b)
- cpack(nsis): fix install root escaping and dump NSIS logs (a511736)
- cmake(win): use relative install dir for CPack NSIS (783c4af)
- ci(windows): surface NSIS cpack failures and verify makensis (1ec52d3)
- ci(windows): fail when NSIS package is missing (2469e38)
- ci(windows): publish NSIS installer in artifacts (2035e0f)
- ci: make NSIS detection non-blocking in windows workflow (dcb6d89)
- ci: relax NSIS installer verification in windows workflow (73b0384)
- ci: ensure windows NSIS installer generation (17f6235)
- ci: fix linux install prefix and macos workflow syntax (e8f48cc)
- ci: add platform-specific packaging workflows (5d9ba2f)
- chore: remove autotools files and update CI/build config (2f59e7e)
- Fix static analysis: null safety, buffer bounds, sys/file.h, strncat CWE-120 (39ce8a6)
- added build docs (678df8b)
- Fixed security issues (3d8443e)
- Fix macOS Comm API compatibility with can232 driver (d3dc8c1)
- Fix Makefile paths: use third-party/vscp; add canal_macro.h wrapper; fix com_macos/com_win32 (fe4555b)
- Fix: Implement complete Windows and macOS serial communication APIs (c93a71b)
- Fix: Add platform-specific serial communication (macOS & Windows COM) (84f1008)
- Fix: Add Windows COM driver implementation (com_win32) (118a7b3)
- Fix: Update GitHub Actions to Node.js 24 compatible versions (5341d35)
- Fix: macOS CMakeLists source file paths (e5380ef)
- Fix: Windows CI workflow path handling issues (f59063a)
- Fix: Add build-time patch for VSCP iconst typo in com.cpp (58802e1)
- Updated upload artifact to valid version (510c839)
- Changed to cmake build system (9c2de26)
- Fixed compiler warning (89a4811)
- Updated copyright year (0e8fe77)
- Updated copyright (26c70e3)

## v1.1.1 - 2020-05-28

- Released 1.1.1 (c272553)
- fix receive data from can after send frame (fb3275c)
- Fixed some warnings (e0d9414)
