# Host protocol (`hostproto`)

A request is four hex digits giving the length of the command, followed by the command. A reply starts with `OKAY` or `FAIL`. After `FAIL`, and after `OKAY` for services that return data, come four hex digits of length and then the text. Some services send nothing after `OKAY`.

```tigr
from hostproto import host_request_frame, is_okay_status, is_fail_status
from hostproto import hex4_len_of, payload_text_of, adb_version_of

def main() -> None:
    request = host_request_frame("host:version")
    assert request == "000chost:version"

    # A reply to host:version, as received from the server.
    reply = "OKAY00040029"
    assert is_okay_status(reply[0:4])
    rest = reply[4:]
    assert hex4_len_of(rest) == 4
    assert adb_version_of(payload_text_of(rest)) == 41

    failure = "FAIL000eno such device"
    assert is_fail_status(failure[0:4])
    print(payload_text_of(failure[4:]))

main()
```

## Functions

| Function | Result |
|---|---|
| `host_request_frame(cmd: str) -> str` | the command with its four-digit length prefix |
| `request_cmd_len(frame: str) -> int` | the length read from a request frame |
| `request_cmd_text(frame: str) -> str` | the command text of a request frame |
| `is_okay_status(status4: str) -> bool` | the status is `OKAY` |
| `is_fail_status(status4: str) -> bool` | the status is `FAIL` |
| `hex4_len_of(reply_after_status: str) -> int` | the length read from the first four characters after the status |
| `payload_text_of(reply_after_status: str) -> str` | the text that follows that length |
| `adb_version_of(version_reply_payload: str) -> int` | the `host:version` payload read as a hex number |

Constants: `STATUS_OKAY`, `STATUS_FAIL`.

Commands and reply texts must be ASCII, and a command can be at most 65535 characters. See [Troubleshooting](troubleshooting.md).
