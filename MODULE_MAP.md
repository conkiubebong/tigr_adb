# Module map

## Capabilities

Install `tigr-adb` with `daomai install tigr-adb`. Public imports are `hostproto`, `shellv2`, `syncproto` and `bytesutil`. The distribution depends on `tigr-bytesutil` v0.1.5. Release verification covers Windows x64 and Linux x64.

| Task | Public API | Source |
| --- | --- | --- |
| Build a length-prefixed host request and interpret status, length and version replies | `hostproto.host_request_frame`, `is_okay_status`, `hex4_len_of`, `adb_version_of` | `adb_client/protocol/host.tg` |
| Frame or parse separate shell streams and exit status | `shellv2.construct_packet_hex`, `packet_tag_at`, `packet_exit_code_at`, `stream_is_well_formed` | `adb_client/protocol/shell_v2.tg` |
| Build sync request and transfer frames, and read metadata or failure replies | `syncproto.stat_request_hex`, `send_request_hex`, `recv_request_hex`, `data_chunk_hex`, `stat_reply_size_at`, `generic_fail_text_at` | `adb_client/protocol/sync.tg` |
| Convert hex, ASCII length fields and little-endian values used in frames | `bytesutil.hex4_of_int`, `adb_hex_to_str`, `u32_le_at`, `u32_le_hex` | `adb_client/wire/bytes.tg` |

The module handles in-memory protocol frames. The application supplies the transport and complete input; binary helper offsets count raw bytes.

See the [consumer example](README.md#import).

Generated from the current .tg source tree for **tigr-adb**.

- Distribution/import identifiers: `bytesutil, hostproto, shellv2, syncproto`

## Source ownership

- `bytesutil.tg`
- `hostproto.tg`
- `shellv2.tg`
- `syncproto.tg`
- `adb_client/protocol/host.tg`
- `adb_client/protocol/shell_v2.tg`
- `adb_client/protocol/sync.tg`
- `adb_client/wire/bytes.tg`

## Public API

- `adb_client/protocol/host.tg` — `adb_version_of(version_reply_payload: str)`
- `adb_client/protocol/host.tg` — `hex4_len_of(reply_after_status: str)`
- `adb_client/protocol/host.tg` — `host_request_frame(cmd: str)`
- `adb_client/protocol/host.tg` — `is_fail_status(status4: str)`
- `adb_client/protocol/host.tg` — `is_okay_status(status4: str)`
- `adb_client/protocol/host.tg` — `payload_text_of(reply_after_status: str)`
- `adb_client/protocol/host.tg` — `request_cmd_len(frame: str)`
- `adb_client/protocol/host.tg` — `request_cmd_text(frame: str)`
- `adb_client/protocol/shell_v2.tg` — `construct_close_stdin_packet_hex()`
- `adb_client/protocol/shell_v2.tg` — `construct_exit_packet_hex(exit_code: int)`
- `adb_client/protocol/shell_v2.tg` — `construct_packet_hex(tag: int, payload_hex: str)`
- `adb_client/protocol/shell_v2.tg` — `construct_stderr_packet_hex(payload_hex: str)`
- `adb_client/protocol/shell_v2.tg` — `construct_stdin_packet_hex(payload_hex: str)`
- `adb_client/protocol/shell_v2.tg` — `construct_stdout_packet_hex(payload_hex: str)`
- `adb_client/protocol/shell_v2.tg` — `packet_exit_code_at(hex_str: str, byte_pos: int)`
- `adb_client/protocol/shell_v2.tg` — `packet_payload_hex_at(hex_str: str, byte_pos: int)`
- `adb_client/protocol/shell_v2.tg` — `packet_payload_len_at(hex_str: str, byte_pos: int)`
- `adb_client/protocol/shell_v2.tg` — `packet_tag_at(hex_str: str, byte_pos: int)`
- `adb_client/protocol/shell_v2.tg` — `packet_total_len_at(hex_str: str, byte_pos: int)`
- `adb_client/protocol/shell_v2.tg` — `stream_is_well_formed(hex_str: str)`
- `adb_client/protocol/sync.tg` — `data_chunk_hex(payload_hex: str)`
- `adb_client/protocol/sync.tg` — `done_frame_hex(mtime: int)`
- `adb_client/protocol/sync.tg` — `generic_fail_text_at(hex_str: str, byte_pos: int)`
- `adb_client/protocol/sync.tg` — `generic_frame_hex(id4: str, arg_hex: str)`
- `adb_client/protocol/sync.tg` — `generic_id_at(hex_str: str, byte_pos: int)`
- `adb_client/protocol/sync.tg` — `generic_len_at(hex_str: str, byte_pos: int)`
- `adb_client/protocol/sync.tg` — `generic_payload_hex_at(hex_str: str, byte_pos: int)`
- `adb_client/protocol/sync.tg` — `generic_total_len_at(hex_str: str, byte_pos: int)`
- `adb_client/protocol/sync.tg` — `is_data_id(id4: str)`
- `adb_client/protocol/sync.tg` — `is_done_id(id4: str)`
- `adb_client/protocol/sync.tg` — `is_fail_id(id4: str)`
- `adb_client/protocol/sync.tg` — `is_okay_id(id4: str)`
- `adb_client/protocol/sync.tg` — `recv_request_hex(path: str)`
- `adb_client/protocol/sync.tg` — `send_request_hex(path: str, mode: int)`
- `adb_client/protocol/sync.tg` — `stat_reply_exists(hex_str: str, byte_pos: int)`
- `adb_client/protocol/sync.tg` — `stat_reply_id_at(hex_str: str, byte_pos: int)`
- `adb_client/protocol/sync.tg` — `stat_reply_mode_at(hex_str: str, byte_pos: int)`
- `adb_client/protocol/sync.tg` — `stat_reply_mtime_at(hex_str: str, byte_pos: int)`
- `adb_client/protocol/sync.tg` — `stat_reply_size_at(hex_str: str, byte_pos: int)`
- `adb_client/protocol/sync.tg` — `stat_request_hex(path: str)`
- `adb_client/wire/bytes.tg` — `adb_hex_byte_at(hex_str: str, pos: int)`
- `adb_client/wire/bytes.tg` — `adb_hex_digit_value(ch: str)`
- `adb_client/wire/bytes.tg` — `adb_hex_to_str(hex_str: str)`
- `adb_client/wire/bytes.tg` — `hex_slice(hex_str: str, byte_start: int, byte_len: int)`
- `adb_client/wire/bytes.tg` — `hex4_of_int(n: int)`
- `adb_client/wire/bytes.tg` — `int_of_hex_text(s: str)`
- `adb_client/wire/bytes.tg` — `u32_le_at(hex_str: str, byte_pos: int)`
- `adb_client/wire/bytes.tg` — `u32_le_hex(n: int)`

## Dependencies

- `bytesutil.tg` → `adb_client.wire.bytes`
- `bytesutil.tg` → `hexcodec`
- `bytesutil.tg` → `strbytes`
- `hostproto.tg` → `adb_client.protocol.host`
- `hostproto.tg` → `bytesutil`
- `shellv2.tg` → `adb_client.protocol.shell_v2`
- `shellv2.tg` → `bytesutil`
- `syncproto.tg` → `adb_client.protocol.sync`
- `syncproto.tg` → `bytesutil`
- `adb_client/protocol/host.tg` → `bytesutil`
- `adb_client/protocol/shell_v2.tg` → `bytesutil`
- `adb_client/protocol/sync.tg` → `bytesutil`
- `adb_client/wire/bytes.tg` → `hexcodec`
- `adb_client/wire/bytes.tg` → `strbytes`
