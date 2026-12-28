# Module map

## Capabilities

Install `tigr_adb` with `daomai install tigr_adb`. Public imports are `adbclient`, `hostproto`, `shellv2`, `syncproto` and `bytesutil`; `adb` re-exports the last four. `adbclient` (Windows x64) needs `tigr_net`, `tigr_fs` and `tigr_win32`; the protocol imports need `tigr_bytesutil` and also run on Linux x64. Upstream attribution: [LICENSE-UPSTREAM](LICENSE-UPSTREAM).

| Task | Public API | Source |
| --- | --- | --- |
| Talk to a running adb server: devices, shell, stat, push, pull, install | `adbclient.AdbClient` | `adb/client/client.tg`, `adb/client/link.tg` |
| Build a length-prefixed host request and interpret status, length and version replies | `hostproto.host_request_frame`, `is_okay_status`, `hex4_len_of`, `adb_version_of` | `adb/protocol/host.tg` |
| Frame or parse separate shell streams and exit status | `shellv2.construct_packet_hex`, `packet_tag_at`, `packet_exit_code_at`, `stream_is_well_formed` | `adb/protocol/shell_v2.tg` |
| Build sync request and transfer frames, and read metadata or failure replies | `syncproto.stat_request_hex`, `send_request_hex`, `recv_request_hex`, `data_chunk_hex`, `stat_reply_size_at`, `generic_fail_text_at` | `adb/protocol/sync.tg` |
| Convert hex, ASCII length fields and little-endian values used in frames | `bytesutil.hex4_of_int`, `adb_hex_to_str`, `u32_le_at`, `u32_le_hex` | `adb/wire/bytes.tg` |

The protocol imports handle in-memory frames: the application supplies the transport and complete input; binary helper offsets count raw bytes. `adbclient` is the ready-made transport.

See the [documentation](docs/README.md) and the [consumer example](https://github.com/conkiubebong/tigr_adb#quick-start).

Generated from the current .tg source tree for **tigr_adb**.

- Distribution/import identifiers: `adbclient, bytesutil, hostproto, shellv2, syncproto`

## Source ownership

- `bytesutil.tg`
- `hostproto.tg`
- `shellv2.tg`
- `syncproto.tg`
- `adbclient.tg`
- `adb/__init__.tg`
- `adb/client/link.tg`
- `adb/client/client.tg`
- `examples/adbcli.tg`
- `adb/protocol/host.tg`
- `adb/protocol/shell_v2.tg`
- `adb/protocol/sync.tg`
- `adb/wire/bytes.tg`

## Public API

- `adb/protocol/host.tg` — `adb_version_of(version_reply_payload: str)`
- `adb/protocol/host.tg` — `hex4_len_of(reply_after_status: str)`
- `adb/protocol/host.tg` — `host_request_frame(cmd: str)`
- `adb/protocol/host.tg` — `is_fail_status(status4: str)`
- `adb/protocol/host.tg` — `is_okay_status(status4: str)`
- `adb/protocol/host.tg` — `payload_text_of(reply_after_status: str)`
- `adb/protocol/host.tg` — `request_cmd_len(frame: str)`
- `adb/protocol/host.tg` — `request_cmd_text(frame: str)`
- `adb/protocol/shell_v2.tg` — `construct_close_stdin_packet_hex()`
- `adb/protocol/shell_v2.tg` — `construct_exit_packet_hex(exit_code: int)`
- `adb/protocol/shell_v2.tg` — `construct_packet_hex(tag: int, payload_hex: str)`
- `adb/protocol/shell_v2.tg` — `construct_stderr_packet_hex(payload_hex: str)`
- `adb/protocol/shell_v2.tg` — `construct_stdin_packet_hex(payload_hex: str)`
- `adb/protocol/shell_v2.tg` — `construct_stdout_packet_hex(payload_hex: str)`
- `adb/protocol/shell_v2.tg` — `packet_exit_code_at(hex_str: str, byte_pos: int)`
- `adb/protocol/shell_v2.tg` — `packet_payload_hex_at(hex_str: str, byte_pos: int)`
- `adb/protocol/shell_v2.tg` — `packet_payload_len_at(hex_str: str, byte_pos: int)`
- `adb/protocol/shell_v2.tg` — `packet_tag_at(hex_str: str, byte_pos: int)`
- `adb/protocol/shell_v2.tg` — `packet_total_len_at(hex_str: str, byte_pos: int)`
- `adb/protocol/shell_v2.tg` — `stream_is_well_formed(hex_str: str)`
- `adb/protocol/sync.tg` — `data_chunk_hex(payload_hex: str)`
- `adb/protocol/sync.tg` — `done_frame_hex(mtime: int)`
- `adb/protocol/sync.tg` — `generic_fail_text_at(hex_str: str, byte_pos: int)`
- `adb/protocol/sync.tg` — `generic_frame_hex(id4: str, arg_hex: str)`
- `adb/protocol/sync.tg` — `generic_id_at(hex_str: str, byte_pos: int)`
- `adb/protocol/sync.tg` — `generic_len_at(hex_str: str, byte_pos: int)`
- `adb/protocol/sync.tg` — `generic_payload_hex_at(hex_str: str, byte_pos: int)`
- `adb/protocol/sync.tg` — `generic_total_len_at(hex_str: str, byte_pos: int)`
- `adb/protocol/sync.tg` — `is_data_id(id4: str)`
- `adb/protocol/sync.tg` — `is_done_id(id4: str)`
- `adb/protocol/sync.tg` — `is_fail_id(id4: str)`
- `adb/protocol/sync.tg` — `is_okay_id(id4: str)`
- `adb/protocol/sync.tg` — `recv_request_hex(path: str)`
- `adb/protocol/sync.tg` — `send_request_hex(path: str, mode: int)`
- `adb/protocol/sync.tg` — `stat_reply_exists(hex_str: str, byte_pos: int)`
- `adb/protocol/sync.tg` — `stat_reply_id_at(hex_str: str, byte_pos: int)`
- `adb/protocol/sync.tg` — `stat_reply_mode_at(hex_str: str, byte_pos: int)`
- `adb/protocol/sync.tg` — `stat_reply_mtime_at(hex_str: str, byte_pos: int)`
- `adb/protocol/sync.tg` — `stat_reply_size_at(hex_str: str, byte_pos: int)`
- `adb/protocol/sync.tg` — `stat_request_hex(path: str)`
- `adb/wire/bytes.tg` — `adb_hex_byte_at(hex_str: str, pos: int)`
- `adb/wire/bytes.tg` — `adb_hex_digit_value(ch: str)`
- `adb/wire/bytes.tg` — `adb_hex_to_str(hex_str: str)`
- `adb/wire/bytes.tg` — `hex_slice(hex_str: str, byte_start: int, byte_len: int)`
- `adb/wire/bytes.tg` — `hex4_of_int(n: int)`
- `adb/wire/bytes.tg` — `int_of_hex_text(s: str)`
- `adb/wire/bytes.tg` — `u32_le_at(hex_str: str, byte_pos: int)`
- `adb/wire/bytes.tg` — `u32_le_hex(n: int)`

## Dependencies

- `adb/__init__.tg` → `bytesutil`
- `adb/__init__.tg` → `hostproto`
- `adb/__init__.tg` → `shellv2`
- `adb/__init__.tg` → `syncproto`
- `bytesutil.tg` → `adb.wire.bytes`
- `bytesutil.tg` → `hexcodec`
- `bytesutil.tg` → `strbytes`
- `hostproto.tg` → `adb.protocol.host`
- `hostproto.tg` → `bytesutil`
- `shellv2.tg` → `adb.protocol.shell_v2`
- `shellv2.tg` → `bytesutil`
- `syncproto.tg` → `adb.protocol.sync`
- `syncproto.tg` → `bytesutil`
- `adb/protocol/host.tg` → `bytesutil`
- `adb/protocol/shell_v2.tg` → `bytesutil`
- `adb/protocol/sync.tg` → `bytesutil`
- `adb/wire/bytes.tg` → `hexcodec`
- `adb/wire/bytes.tg` → `strbytes`
