# Architecture and testing

## Source layout

| Path | Role |
|---|---|
| `hostproto.tg`, `shellv2.tg`, `syncproto.tg`, `bytesutil.tg` (repository root) | the public imports |
| `adb/__init__.tg` | re-exports all four |
| `adbclient.tg` | public import of the socket client |
| `adb/client/link.tg`, `client.tg` | connection to the adb server and the device services |
| `examples/adbcli.tg` | command-line example |
| `adb/protocol/host.tg`, `shell_v2.tg`, `sync.tg` | protocol framing |
| `adb/wire/bytes.tg` | hex and integer helpers |

Import from the public names, not from `adb.protocol` or `adb.wire`. Signatures and import edges are listed in the [module map](../MODULE_MAP.md).

The framing follows the ADB client of the DaoMaiViewPhone application, as noted in the source files.

## Dependency

`tigr_bytesutil` supplies `hexcodec` and `strbytes`. `adbclient` also uses `tigr_net` (sockets), `tigr_fs` and `tigr_win32` (files).

## Platforms

The protocol imports are pure Tigr without operating system calls (Windows x64 and Linux x64). `adbclient` is Windows x64 only.

## Tests

`tests/run_tests.ps1` runs `tests/test_hostproto.tg` (byte layout and reply parsing) and, on Windows, `tests/test_client.tg` against `tests/fake_server.tg` on a free loopback port. It never talks to a real adb server.

```powershell
pwsh tests/run_tests.ps1            # dependencies checked out beside the repository
pwsh tests/run_tests.ps1 -Deps DIR  # or in another folder
```

[update.json](https://github.com/conkiubebong/tigr_adb/blob/main/update.json) records the release ZIP, its SHA-256, the public imports and the dependencies.
