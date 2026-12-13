# Configuration and flags

A host opens a CANAL driver with a **configuration string** and **flags**
(`CanalOpen(const char *pDevice, unsigned long flags)`).

## Configuration string

```
comport;baudrate;mask;filter;bus-speed[;btr0;btr1]
```

All parts are optional.

| Part | Default | Description |
| :--- | :------ | :---------- |
| `comport` | Linux `/dev/ttyS0`, Windows `1` | The serial port. Linux and macOS: a device such as `/dev/ttyUSB0`. Windows: the number of the COM port (`5` for COM5). |
| `baudrate` | Linux 57600, Windows 115200 | Baud rate of the serial port. It must be the rate set in the adapter. |
| `mask` | 0 | Read but not used at open (see below). Decimal or hex with `0x`. |
| `filter` | 0 | Read but not used at open. |
| `bus-speed` | 125 | CAN bit rate in kbit/s: 10, 20, 50, 100, 125, 250, 500, 800 or 1000. |
| `btr0`, `btr1` | | SJA1000 bit timing registers, **decimal**. When either is not 0 they are used instead of `bus-speed`. |

Examples:

| String | Means |
| :----- | :---- |
| `/dev/ttyUSB0;115200;0;0;500` | USB serial adapter at 115200 baud, CAN at 500 kbit/s |
| `5;115200;0;0;1000` | COM5 at 115200 baud, CAN at 1 Mbit/s (Windows) |
| `/dev/ttyUSB1;57600;0;0;0;9;28` | CAN at 50 kbit/s with BTR0 = 0x09, BTR1 = 0x1C |

`CanalSetBaudrate` is not supported; the CAN bit rate is set at open.

## Flags

Not used. Set them to 0.

## Filter and mask

The adapter has its own acceptance code and mask (SJA1000 style, see the
CAN232 manual); they do not work like the CANAL filter. `CanalSetFilter` and
`CanalSetMask` send them to the adapter (`M` and `m` commands). The mask and
filter in the configuration string are not sent; the adapter receives all
frames after open.

## Use it in the VSCP daemon

```json
"drivers": {
  "level1": [
    {
      "enable": true,
      "name": "can232",
      "config": "/dev/ttyUSB0;115200;0;0;125",
      "flags": 0,
      "translation": 0,
      "path": "/var/lib/vscp/drivers/level1/vscpl1drv-can232.so",
      "guid": "FF:FF:FF:FF:FF:FF:FF:F5:00:00:00:00:00:00:00:00"
    }
  ]
}
```
