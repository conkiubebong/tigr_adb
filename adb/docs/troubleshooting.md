# Troubleshooting

The parsing functions expect complete, well-formed input. They do not validate it for you.

| Symptom | Cause | What to do |
|---|---|---|
| A host command with non-ASCII characters is rejected or cut short | `host_request_frame` writes the number of characters, not of UTF-8 bytes. `payload_text_of` counts the same way | use `hostproto` with ASCII text only |
| A very long host command gets a wrong prefix | the prefix holds 16 bits, so a length above 65535 wraps | keep commands within 65535 characters |
| `trap: index out of range` while reading a frame | the header is incomplete | wait until the whole header has arrived; check shell streams with `stream_is_well_formed` |
| A payload is shorter than its declared length | the frame is truncated; `packet_payload_hex_at` and `generic_payload_hex_at` return what is there | compare the received byte count with `packet_total_len_at` or `generic_total_len_at` |
| Wrong numbers from `int_of_hex_text` or `hex4_len_of` | the text holds a character that is not a hex digit | check the reply before parsing it |
| Wrong values from a STAT reply | it was read with `generic_*` functions | use the `stat_reply_*` functions, see [Sync](sync.md) |
| Offsets point to the wrong place | `byte_pos` counts bytes, while `len()` of a hex string counts characters | divide the string length by 2, or use `hex_byte_len` |
