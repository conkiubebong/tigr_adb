# tigr-adb

Encode ADB host, shell and sync protocol messages.

## Capabilities

Install `tigr-adb` with `daomai install tigr-adb`. Public imports are `hostproto`, `shellv2`, `syncproto` and `bytesutil`. The distribution depends on `tigr-bytesutil` v0.1.5. Release verification covers Windows x64 and Linux x64.

| Task | Public API | Source |
| --- | --- | --- |
| Build a length-prefixed host request and interpret status, length and version replies | `hostproto.host_request_frame`, `is_okay_status`, `hex4_len_of`, `adb_version_of` | `adb_client/protocol/host.tg` |
| Frame or parse separate shell streams and exit status | `shellv2.construct_packet_hex`, `packet_tag_at`, `packet_exit_code_at`, `stream_is_well_formed` | `adb_client/protocol/shell_v2.tg` |
| Build sync request and transfer frames, and read metadata or failure replies | `syncproto.stat_request_hex`, `send_request_hex`, `recv_request_hex`, `data_chunk_hex`, `stat_reply_size_at`, `generic_fail_text_at` | `adb_client/protocol/sync.tg` |
| Convert hex, ASCII length fields and little-endian values used in frames | `bytesutil.hex4_of_int`, `adb_hex_to_str`, `u32_le_at`, `u32_le_hex` | `adb_client/wire/bytes.tg` |

The module handles in-memory protocol frames. The application supplies the transport and complete input; binary helper offsets count raw bytes.

## Install

Run from the consumer project's directory.

```sh
daomai install tigr-bytesutil-0.1.5
daomai install tigr-adb
```

You can also pass the ZIP URL from the [latest release](https://github.com/conkiubebong/tigr-adb/releases/latest) to `daomai install`.

## Import

Save as `app.tg` and run `daomai run app.tg` after installation:

```tigr
from hostproto import host_request_frame

assert host_request_frame("host:version") == "000chost:version"
print("ADB host frame verified")
```

Public imports include `bytesutil`, `hostproto`, `shellv2`, `syncproto`.

Public entry files are at the repository root, matching the layout of the release ZIP.

## Test

From this repository, check out any dependency repos beside it and run the release-profile test.

```sh
daomai build tests/test_hostproto.tg --path . --path ../tigr-bytesutil --release -o module-test
./module-test
```

On Windows use `module-test.exe` for the output and executable. Verified native hosts: windows-x64, linux-x64.

## Metadata and license

[update.json](update.json) records the release ZIP, SHA-256, public imports and dependencies.

[LICENSE-APACHE](LICENSE-APACHE), [LICENSE-MIT](LICENSE-MIT)
## API reference

Import from the module in the first column, for example `from shellv2 import packet_tag_at`. These helpers work on in-memory frames. Applications supply the transport and complete frames. In hex-encoded binary frames, `byte_pos` counts raw bytes.

| Import | API | Purpose |
| --- | --- | --- |
| `hostproto` | `host_request_frame`, `request_cmd_len`, `request_cmd_text` | Encode or read an ASCII command with a four-digit hex length. Use commands that fit in 16 bits. |
| `hostproto` | `STATUS_OKAY`, `STATUS_FAIL`, `is_okay_status`, `is_fail_status` | Recognize the four-character host response status. |
| `hostproto` | `hex4_len_of`, `payload_text_of`, `adb_version_of` | Read a length and payload after the status, or decode the hex protocol version. |
| `shellv2` | `SHELL_HEADER_LEN`, `SHELL_ID_*`, `construct_packet_hex` | Describe the five-byte packet header and construct a packet from a tag and hex payload. |
| `shellv2` | `construct_stdout_packet_hex`, `construct_stderr_packet_hex`, `construct_stdin_packet_hex`, `construct_exit_packet_hex`, `construct_close_stdin_packet_hex` | Construct packets for individual shell channels and lifecycle events. |
| `shellv2` | `packet_tag_at`, `packet_payload_len_at`, `packet_total_len_at`, `packet_payload_hex_at`, `packet_exit_code_at` | Read fields from a complete packet, including the exit byte or `255` for empty exit payload. |
| `shellv2` | `stream_is_well_formed` | Check packet header and payload bounds in a concatenated hex stream. |
| `syncproto` | `ID_*`, `SYNC_GENERIC_HEADER_LEN`, `SYNC_STAT_REPLY_LEN` | Identify sync command and response tags and fixed header sizes. |
| `syncproto` | `generic_frame_hex`, `stat_request_hex`, `send_request_hex`, `recv_request_hex`, `data_chunk_hex`, `done_frame_hex` | Encode generic sync frames, file metadata requests, send/receive requests, data blocks and transfer completion. |
| `syncproto` | `generic_id_at`, `generic_len_at`, `generic_payload_hex_at`, `generic_total_len_at`, `generic_fail_text_at` | Read the tag, declared payload length, payload, total frame length or failure text. Use these on the corresponding length-prefixed frame. |
| `syncproto` | `stat_reply_id_at`, `stat_reply_mode_at`, `stat_reply_size_at`, `stat_reply_mtime_at`, `stat_reply_exists` | Read the fixed STAT reply fields or check its file-exists indicator. |
| `syncproto` | `is_okay_id`, `is_fail_id`, `is_data_id`, `is_done_id` | Match the corresponding four-character sync reply ID. |
| `bytesutil` | `adb_hex_digit_value`, `adb_hex_byte_at`, `adb_hex_to_str`, `int_of_hex_text`, `hex4_of_int` | Convert trusted hex input to digits, bytes, UTF-8 text or integers, and encode four-digit lengths. `adb_hex_byte_at` takes a hex character offset. |
| `bytesutil` | `u32_le_hex`, `u32_le_at`, `hex_slice`, `POW2_32` | Convert little-endian 32-bit fields, slice hex by byte offsets and access the 32-bit modulus. |
| `bytesutil` | `byte_to_hex`, `hex_byte_len`, `str_to_hex` | Re-export byte, hex-length and UTF-8 encoding helpers from `tigr-bytesutil`. |

### `hostproto`

- `host_request_frame(cmd: str) -> str` — Prefix a host command with its four-digit hex byte length.
- `is_okay_status(status4: str) -> bool` — Test whether the four-character status is OKAY.
- `is_fail_status(status4: str) -> bool` — Test whether the four-character status is FAIL.
- `hex4_len_of(reply_after_status: str) -> int` — Read the first four hex characters after the status as a payload length.
- `payload_text_of(reply_after_status: str) -> str` — Extract the length-prefixed text after the response status.
- `request_cmd_len(frame: str) -> int` — Read the command length from a request frame.
- `request_cmd_text(frame: str) -> str` — Extract the framed command text.
- `adb_version_of(version_reply_payload: str) -> int` — Convert a host-version payload from hex to an integer.

### `shellv2`

- `construct_packet_hex(tag: int, payload_hex: str) -> str` — Encode a shell v2 packet from a channel tag and hex payload.
- `construct_stdout_packet_hex(payload_hex: str) -> str` — Encode bytes for the stdout channel.
- `construct_stderr_packet_hex(payload_hex: str) -> str` — Encode bytes for the stderr channel.
- `construct_exit_packet_hex(exit_code: int) -> str` — Encode the one-byte exit status in a shell exit packet.
- `construct_stdin_packet_hex(payload_hex: str) -> str` — Encode bytes for the stdin channel.
- `construct_close_stdin_packet_hex() -> str` — Encode the empty close-stdin packet.
- `packet_tag_at(hex_str: str, byte_pos: int) -> int` — Read the channel tag at a packet byte offset.
- `packet_payload_len_at(hex_str: str, byte_pos: int) -> int` — Read the little-endian payload length at a packet byte offset.
- `packet_total_len_at(hex_str: str, byte_pos: int) -> int` — Return the header size plus declared payload size.
- `packet_payload_hex_at(hex_str: str, byte_pos: int) -> str` — Extract the packet payload as hex.
- `packet_exit_code_at(hex_str: str, byte_pos: int) -> int` — Read the exit byte or return 255 for an empty payload.
- `stream_is_well_formed(hex_str: str) -> bool` — Check that all packet headers and declared payloads fit in the stream.

### `syncproto`

- `generic_frame_hex(id4: str, arg_hex: str) -> str` — Encode a four-character sync ID with a little-endian length and hex payload.
- `stat_request_hex(path: str) -> str` — Encode a STAT request path.
- `send_request_hex(path: str, mode: int) -> str` — Encode a SEND path and decimal mode.
- `recv_request_hex(path: str) -> str` — Encode a RECV request path.
- `data_chunk_hex(payload_hex: str) -> str` — Encode a DATA frame from hex payload.
- `generic_id_at(hex_str: str, byte_pos: int) -> str` — Read the sync frame identifier.
- `generic_len_at(hex_str: str, byte_pos: int) -> int` — Read the declared length of a length-prefixed frame.
- `generic_payload_hex_at(hex_str: str, byte_pos: int) -> str` — Read the hex payload of a length-prefixed frame.
- `generic_total_len_at(hex_str: str, byte_pos: int) -> int` — Compute the full size of a length-prefixed sync frame.
- `generic_fail_text_at(hex_str: str, byte_pos: int) -> str` — Decode a length-prefixed FAIL payload as text.
- `stat_reply_id_at(hex_str: str, byte_pos: int) -> str` — Read the identifier of a fixed STAT reply.
- `stat_reply_mode_at(hex_str: str, byte_pos: int) -> int` — Read the file mode in a STAT reply.
- `stat_reply_size_at(hex_str: str, byte_pos: int) -> int` — Read the file size in a STAT reply.
- `stat_reply_mtime_at(hex_str: str, byte_pos: int) -> int` — Read the modification time in a STAT reply.
- `stat_reply_exists(hex_str: str, byte_pos: int) -> bool` — Report whether the STAT reply indicates a file exists.
- `done_frame_hex(mtime: int) -> str` — Encode a DONE record with its modification time field.
- `is_okay_id(id4: str) -> bool` — Test for the OKAY reply ID.
- `is_fail_id(id4: str) -> bool` — Test for the FAIL reply ID.
- `is_data_id(id4: str) -> bool` — Test for the DATA reply ID.
- `is_done_id(id4: str) -> bool` — Test for the DONE reply ID.

### `bytesutil`

- `adb_hex_digit_value(ch: str) -> int` — Convert a hexadecimal digit to an integer.
- `adb_hex_byte_at(hex_str: str, pos: int) -> int` — Read a hex byte at a character offset.
- `adb_hex_to_str(hex_str: str) -> str` — Decode hex to text.
- `hex4_of_int(n: int) -> str` — Encode a 16-bit integer as four hex digits.
- `int_of_hex_text(s: str) -> int` — Parse a string of hexadecimal digits.
- `u32_le_hex(n: int) -> str` — Encode an integer as four little-endian bytes in hex.
- `u32_le_at(hex_str: str, byte_pos: int) -> int` — Read four little-endian bytes at a byte offset.
- `hex_slice(hex_str: str, byte_start: int, byte_len: int) -> str` — Extract a range specified in bytes from hex text.


## Module map

See [MODULE_MAP.md](MODULE_MAP.md) for source ownership, public API signatures and import/dependency edges.

