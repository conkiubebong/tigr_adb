# tigr_adb

Encode and parse ADB host, shell v2 and sync protocol messages for Tigr. The module works on in-memory frames: your application supplies the transport and complete input. Tested on Windows x64 and Linux x64.

## Install

Run from your project's directory.

```sh
daomai install tigr-bytesutil-0.1.5
daomai install tigr_adb
```

The module depends on `tigr_bytesutil` v0.1.5. You can also pass the ZIP URL from the [latest release](https://github.com/conkiubebong/tigr_adb/releases/latest) to `daomai install`.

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
| `hostproto` | `host:` request frames and reply parsing | [Host protocol](adb/docs/host-protocol.md) |
| `shellv2` | shell v2 packets and exit status | [Shell v2](adb/docs/shell-v2.md) |
| `syncproto` | sync requests, data frames and STAT replies | [Sync](adb/docs/sync.md) |
| `bytesutil` | hex strings and little-endian fields | [Byte helpers](adb/docs/byte-helpers.md) |
| `adb` | all of the above in one import; in the source now, not in the v0.1.6 release | [Overview](adb/docs/README.md) |

Full index: [adb/docs/README.md](adb/docs/README.md). Licence: [MIT](adb/LICENSE-MIT) or [Apache-2.0](adb/LICENSE-APACHE).
