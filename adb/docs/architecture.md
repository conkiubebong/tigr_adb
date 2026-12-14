# Architecture and testing

## Source layout

| Path | Role |
|---|---|
| `hostproto.tg`, `shellv2.tg`, `syncproto.tg`, `bytesutil.tg` (repository root) | the public imports |
| `adb/__init__.tg` | re-exports all four |
| `adb/protocol/host.tg`, `shell_v2.tg`, `sync.tg` | protocol framing |
| `adb/wire/bytes.tg` | hex and integer helpers |

Import from the public names, not from `adb.protocol` or `adb.wire`. Signatures and import edges are listed in the [module map](../MODULE_MAP.md).

The framing follows the ADB client of the DaoMaiViewPhone application, as noted in the source files.

## Dependency

`tigr-bytesutil` v0.1.5 supplies `hexcodec` and `strbytes`.

## Platforms

The module is pure Tigr and uses no operating system calls. Release verification covers Windows x64 and Linux x64.

## Tests

`tests/test_hostproto.tg` checks the `hostproto` byte layout and reply parsing. It prints `ALL_OK: True` when all checks pass. There is no test file for `shellv2`, `syncproto` or `bytesutil`.

From a repository checkout, with `tigr-bytesutil` checked out beside it:

```sh
daomai build tests/test_hostproto.tg --path . --path ../tigr-bytesutil --release -o module-test
./module-test
```

On Windows use `module-test.exe` for the output and the executable.

[update.json](https://github.com/conkiubebong/tigr-adb/blob/main/update.json) records the release ZIP, its SHA-256, the public imports and the dependencies.
