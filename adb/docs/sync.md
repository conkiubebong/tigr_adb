# Sync (`syncproto`)

The sync protocol has three frame shapes. All are [hex strings](README.md#frames-as-strings).

| Shape | Layout | Used for |
|---|---|---|
| Length-prefixed | 4-character id, little-endian length, payload | STAT, SEND and RECV requests, DATA, FAIL |
| STAT reply | `STAT`, mode, size, mtime (16 bytes, no length field) | the answer to STAT |
| DONE when sending a file | `DONE`, mtime (the field is not a length) | end of a file you send |

Do not read a STAT reply with the `generic_*` functions, or a `DONE` frame's second field as a length.

```tigr
from bytesutil import str_to_hex, u32_le_hex, adb_hex_to_str
from syncproto import stat_request_hex, send_request_hex, data_chunk_hex, done_frame_hex
from syncproto import generic_id_at, generic_payload_hex_at, generic_fail_text_at, is_data_id, is_fail_id
from syncproto import stat_reply_exists, stat_reply_mode_at, stat_reply_size_at, stat_reply_mtime_at

def main() -> None:
    # Ask about a file, then read a STAT reply.
    assert stat_request_hex("/a") == "53544154020000002f61"
    reply = str_to_hex("STAT") + u32_le_hex(33188) + u32_le_hex(5) + u32_le_hex(1700000000)
    assert stat_reply_exists(reply, 0)
    assert stat_reply_mode_at(reply, 0) == 33188
    assert stat_reply_size_at(reply, 0) == 5
    assert stat_reply_mtime_at(reply, 0) == 1700000000

    # The frames that send a file.
    upload = send_request_hex("/a", 33188) + data_chunk_hex(str_to_hex("hello")) + done_frame_hex(1700000000)
    print(len(upload) // 2)

    # Read a DATA frame and a FAIL frame.
    data = data_chunk_hex(str_to_hex("hello"))
    assert is_data_id(generic_id_at(data, 0))
    print(adb_hex_to_str(generic_payload_hex_at(data, 0)))
    failure = str_to_hex("FAIL") + u32_le_hex(9) + str_to_hex("not found")
    assert is_fail_id(generic_id_at(failure, 0))
    print(generic_fail_text_at(failure, 0))

main()
```

## Build frames

| Function | Result |
|---|---|
| `generic_frame_hex(id4: str, arg_hex: str) -> str` | id, length and payload |
| `stat_request_hex(path: str) -> str` | STAT request |
| `send_request_hex(path: str, mode: int) -> str` | SEND request for `<path>,<mode>`, with the mode in decimal |
| `recv_request_hex(path: str) -> str` | RECV request |
| `data_chunk_hex(payload_hex: str) -> str` | DATA frame |
| `done_frame_hex(mtime: int) -> str` | DONE frame carrying the modification time |

## Read frames

| Function | Result |
|---|---|
| `generic_id_at(hex_str: str, byte_pos: int) -> str` | the 4-character id |
| `generic_len_at(hex_str: str, byte_pos: int) -> int` | the declared length |
| `generic_payload_hex_at(hex_str: str, byte_pos: int) -> str` | the payload |
| `generic_total_len_at(hex_str: str, byte_pos: int) -> int` | 8 plus the declared length |
| `generic_fail_text_at(hex_str: str, byte_pos: int) -> str` | the FAIL message as text |
| `stat_reply_id_at(hex_str: str, byte_pos: int) -> str` | the id of a STAT reply |
| `stat_reply_mode_at(hex_str: str, byte_pos: int) -> int` | the file mode |
| `stat_reply_size_at(hex_str: str, byte_pos: int) -> int` | the file size |
| `stat_reply_mtime_at(hex_str: str, byte_pos: int) -> int` | the modification time |
| `stat_reply_exists(hex_str: str, byte_pos: int) -> bool` | the mode is not 0 |
| `is_okay_id(id4: str) -> bool` | the id is `OKAY` |
| `is_fail_id(id4: str) -> bool` | the id is `FAIL` |
| `is_data_id(id4: str) -> bool` | the id is `DATA` |
| `is_done_id(id4: str) -> bool` | the id is `DONE` |

Constants: `ID_STAT`, `ID_SEND`, `ID_RECV`, `ID_DATA`, `ID_DONE`, `ID_OKAY`, `ID_FAIL`, `SYNC_GENERIC_HEADER_LEN` (8), `SYNC_STAT_REPLY_LEN` (16).
