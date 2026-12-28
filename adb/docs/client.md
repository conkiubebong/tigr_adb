# Client: talk to a running adb server

`adbclient` connects to an adb server that is already listening (by default
`127.0.0.1:5037`) and drives devices through it. It never starts or stops a
server. Windows x64 only.

```tigr
from adbclient import AdbClient, AdbShellResult, AdbError

def main() -> None:
    client: AdbClient = AdbClient()
    try:
        for device in client.devices():
            print(device.serial + " " + device.state)
        result: AdbShellResult = client.shell("", "getprop ro.product.model")
        print(str(result.exit_code) + " " + result.out_text())
    except AdbError as e:
        print("error: " + e.message)

main()
```

## API

`AdbClient(port=5037, host="127.0.0.1", timeout_ms=120000)`. `serial` `""` means
the only connected device. `timeout_ms` limits each wait for data; negative
waits for ever (use that for long silent shell commands).

| Call | Result |
|---|---|
| `version()` | server protocol version |
| `devices()` | list of `AdbDevice(serial, state, detail)` |
| `features(serial)` | device feature names |
| `shell(serial, command)` | `AdbShellResult(exit_code, stdout, stderr)`; `stdout`/`stderr` are raw bytes, `out_text()`/`err_text()` decode UTF-8 |
| `stat(serial, remote)` | `AdbStat(mode, size, mtime)`, `exists()`, `is_dir()` |
| `push(serial, local, remote, mode=33206)` | bytes sent |
| `pull(serial, remote, local)` | bytes received |
| `install(serial, apk, options)` | the `Success` line |

Every failure raises `AdbError`; `e.message` is the text.

## Limits

- One file per `push`/`pull`; directories are refused.
- Sync protocol v1 without compression; `stat` sizes are 32-bit.
- `shell` needs shell protocol v2 (Android 7+), closes standard input at once and
  returns the output when the command ends; there is no interactive shell.
- `install` takes one `.apk`: no split APKs, `.apex` or incremental install.
- Local paths are not extended to the long `\\?\` form for file contents.

## Example program

[`examples/adbcli.tg`](../../examples/adbcli.tg):

```sh
daomai run modules/tigr_adb/examples/adbcli.tg devices
daomai run modules/tigr_adb/examples/adbcli.tg -s SERIAL shell ls /sdcard
daomai run modules/tigr_adb/examples/adbcli.tg -s SERIAL push app.log /data/local/tmp/
```
