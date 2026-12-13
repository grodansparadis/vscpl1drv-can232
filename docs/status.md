# Status

`CanalGetStatus` returns the adapter's status in `channel_status`:

| Bit | Description |
| :-- | :---------- |
| 0-7 | TX error counter |
| 8-15 | RX error counter |
| 16 | Overflow, cleared when the status is read |
| 17 | RX warning |
| 18 | TX warning |
| 19 | TX bus passive |
| 20 | RX bus passive |
| 21-28 | Reserved |
| 29 | Bus passive |
| 30 | Bus warning |
| 31 | Bus off |
