# tigr_adb

ADB for Tigr: a client for a running adb server (`adbclient`: devices, shell with exit code, push, pull, install; Windows x64) and pure encoders/parsers for the host, shell v2 and sync protocol messages (Windows x64 and Linux x64).

## Install

Run from your project's directory.

```sh
daomai install tigr_adb
```

The module depends on `tigr_bytesutil`, `tigr_net`, `tigr_fs` and `tigr_win32`. You can also pass the ZIP URL from the [latest release](https://github.com/conkiubebong/tigr_adb/releases/latest) to `daomai install`.

## Quick start

Save as `app.tg` and run `daomai run app.tg`:

```tigr
from hostproto import host_request_frame

def main() -> None:
    assert host_request_frame("host:version") == "000chost:version"
    print("ADB host frame verified")

main()
```

## Imports

| Import | Gives | Page |
|---|---|---|
| `adbclient` | `AdbClient` over a running adb server | [Client](adb/docs/client.md) |
| `hostproto` | `host:` request frames and reply parsing | [Host protocol](adb/docs/host-protocol.md) |
| `shellv2` | shell v2 packets and exit status | [Shell v2](adb/docs/shell-v2.md) |
| `syncproto` | sync requests, data frames and STAT replies | [Sync](adb/docs/sync.md) |
| `bytesutil` | hex strings and little-endian fields | [Byte helpers](adb/docs/byte-helpers.md) |
| `adb` | the four protocol imports below `adbclient` in one | [Overview](adb/docs/README.md) |

Tests: `tests/run_tests.ps1` (uses a fake server on a free port, never a real adb).

Full index: [adb/docs/README.md](adb/docs/README.md). Licence: [MIT](adb/LICENSE-MIT) or [Apache-2.0](adb/LICENSE-APACHE).
