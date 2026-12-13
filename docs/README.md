# vscpl1drv-can232

A VSCP Level I driver, a *CANAL driver*, for the
[Lawicel CAN232](https://www.can232.com/) and other adapters that use the
*slcan* (Lawicel) serial protocol. The adapter connects to a serial port; the
VSCP daemon, VSCP Works and other [CANAL](https://grodansparadis.github.io/vscp-doc-canal) hosts talk to the CAN bus
through it.

* Linux, Windows, macOS and Raspberry Pi.
* Classic CAN, 10 kbit/s to 1 Mbit/s or a bit timing given as SJA1000
  BTR0/BTR1 values.
* Works with the adapter in polled and in auto poll mode.

## Before use

Set up the adapter once (see the CAN232 manual):

* the serial baud rate with the `U` command, for example `U1` for 115200,
* auto poll mode with `X1`,
* time stamps with `Z1`.

On Linux, slcan adapters can also be used through SocketCAN with `slcand`.

## Files

| File | What it is |
| :--- | :--------- |
| `linux/vscpl1drv-can232.cpp`, `linux/can232obj.cpp` | The driver for Linux and macOS. |
| `common/can232obj.cpp`, `common/com_win32.cpp` | The driver for Windows. |
| `common/com_macos.cpp` | The serial port code for macOS. |
| `man/vscpl1drv-can232.1.md` | The man page. |


Copyright (C) 2000-2026 Ake Hedman, Grodans Paradis AB. MIT license.
