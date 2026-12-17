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
* Blocking send and receive (`CanalBlockingSend`, `CanalBlockingReceive`) on
  Linux and macOS, so the VSCP daemon waits for frames instead of polling.

## Important on Linux: access to the serial port

> **The user that runs the program that loads the driver must be allowed to
> read and write the serial port.** Otherwise the driver cannot open the port
> and is not used. The VSCP daemon logs this as *CanalOpen of the level I
> driver failed (handle 0)* (older daemons: *Failed to open driver. Will not
> use it!*).

The [VSCP daemon](https://github.com/grodansparadis/vscp-tcpip-daemon) runs as
the user **vscp**. Serial ports (`/dev/ttyUSB0`, `/dev/ttyACM0`, `/dev/ttyS0`,
…) belong to the group **dialout** on Debian, Ubuntu and Raspberry Pi OS
(`uucp` on some other distributions). Add the vscp user to that group and
restart the daemon:

```bash
sudo usermod -a -G dialout vscp
sudo systemctl restart vscpd
```

Check it:

```bash
ls -l /dev/ttyUSB0          # crw-rw---- 1 root dialout ... : the group of the port
id vscp                     # dialout must be listed among the groups
```

If the port has another group, use that one:
`sudo usermod -a -G "$(stat -c %G /dev/ttyUSB0)" vscp`.

The same applies to your own user when you use the driver in
[VSCP Works](https://github.com/grodansparadis/vscp-works-qt) or
[vscp-cli](https://github.com/grodansparadis/vscp-cli):
`sudo usermod -a -G dialout $USER`, then log out and in again (a new group is
only seen by new logins).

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
