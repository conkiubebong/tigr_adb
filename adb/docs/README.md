# tigr_adb documentation

`adbclient` talks to a running adb server over TCP. The other imports only build and read the messages of three ADB protocols: you send and receive the bytes yourself and pass complete frames to the parsing functions.

| Page | Contents |
|---|---|
| [Client](client.md) | `adbclient`: devices, shell, push, pull, install |
| [Host protocol](host-protocol.md) | `hostproto`: `host:` commands and their replies |
| [Shell v2](shell-v2.md) | `shellv2`: stdin, stdout, stderr and exit packets |
| [Sync](sync.md) | `syncproto`: STAT, SEND, RECV, DATA and DONE |
| [Byte helpers](byte-helpers.md) | `bytesutil`: hex strings and little-endian fields |
| [Architecture and testing](architecture.md) | source layout, dependency, platforms, tests |
| [Troubleshooting](troubleshooting.md) | input limits and common mistakes |

## Frames as strings

- `hostproto` frames are ordinary `str` values, such as `"000chost:version"`.
- Shell v2 and sync frames are binary. They are held as hex strings, two hex characters per byte: the bytes `O`, `K` are `"4f4b"`.
- A `byte_pos` argument counts bytes of the frame, not hex characters. The one exception is `adb_hex_byte_at`, which takes a hex character offset.

## One import

`adb` re-exports every public name of `hostproto`, `shellv2`, `syncproto` and `bytesutil`, so `from adb import host_request_frame, stat_request_hex` works. `adbclient` is imported on its own.
