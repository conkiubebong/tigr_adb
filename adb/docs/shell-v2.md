# Shell v2 (`shellv2`)

A packet is one byte of channel id, a four-byte little-endian payload length, and the payload. All functions take and return [hex strings](README.md#frames-as-strings).

| Constant | Value | Channel |
|---|---|---|
| `SHELL_ID_STDIN` | 0 | stdin, to the device |
| `SHELL_ID_STDOUT` | 1 | stdout |
| `SHELL_ID_STDERR` | 2 | stderr |
| `SHELL_ID_EXIT` | 3 | exit status, one byte |
| `SHELL_ID_CLOSE_STDIN` | 4 | close stdin |
| `SHELL_ID_WINDOW_SIZE_CHANGE` | 5 | terminal window size |
| `SHELL_ID_INVALID` | 255 | invalid |

`SHELL_HEADER_LEN` is 5.

## Read a stream

Check a received stream with `stream_is_well_formed` before walking it.

```tigr
from bytesutil import str_to_hex, adb_hex_to_str
from shellv2 import construct_stdout_packet_hex, construct_exit_packet_hex, stream_is_well_formed
from shellv2 import packet_tag_at, packet_payload_hex_at, packet_exit_code_at, packet_total_len_at
from shellv2 import SHELL_ID_STDOUT, SHELL_ID_EXIT

def main() -> None:
    stream = construct_stdout_packet_hex(str_to_hex("hi")) + construct_exit_packet_hex(0)
    assert stream == "010200000068690301000000" + "00"
    assert stream_is_well_formed(stream)

    total = len(stream) // 2
    pos = 0
    while pos < total:
        tag = packet_tag_at(stream, pos)
        if tag == SHELL_ID_STDOUT:
            print(adb_hex_to_str(packet_payload_hex_at(stream, pos)))
        elif tag == SHELL_ID_EXIT:
            print(packet_exit_code_at(stream, pos))
        pos = pos + packet_total_len_at(stream, pos)

main()
```

## Functions

| Function | Result |
|---|---|
| `construct_packet_hex(tag: int, payload_hex: str) -> str` | a packet with any channel id |
| `construct_stdin_packet_hex(payload_hex: str) -> str` | a stdin packet |
| `construct_stdout_packet_hex(payload_hex: str) -> str` | a stdout packet |
| `construct_stderr_packet_hex(payload_hex: str) -> str` | a stderr packet |
| `construct_exit_packet_hex(exit_code: int) -> str` | an exit packet; only the low 8 bits of the code are kept |
| `construct_close_stdin_packet_hex() -> str` | an empty close-stdin packet |
| `packet_tag_at(hex_str: str, byte_pos: int) -> int` | the channel id |
| `packet_payload_len_at(hex_str: str, byte_pos: int) -> int` | the declared payload length |
| `packet_total_len_at(hex_str: str, byte_pos: int) -> int` | header length plus declared payload length |
| `packet_payload_hex_at(hex_str: str, byte_pos: int) -> str` | the payload |
| `packet_exit_code_at(hex_str: str, byte_pos: int) -> int` | the first payload byte, or 255 if the payload is empty |
| `stream_is_well_formed(hex_str: str) -> bool` | every header and declared payload fits in the stream |
