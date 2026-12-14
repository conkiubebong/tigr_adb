# Byte helpers (`bytesutil`)

Helpers for the [hex strings](README.md#frames-as-strings) used by shell v2 and sync frames, and for the four-digit lengths of the host protocol.

```tigr
from bytesutil import str_to_hex, adb_hex_to_str, adb_hex_byte_at, hex_byte_len, hex_slice
from bytesutil import hex4_of_int, int_of_hex_text, u32_le_hex, u32_le_at

def main() -> None:
    frame = str_to_hex("OKAY") + u32_le_hex(258)
    assert frame == "4f4b415902010000"
    assert hex_byte_len(frame) == 8
    assert adb_hex_to_str(hex_slice(frame, 0, 4)) == "OKAY"
    assert u32_le_at(frame, 4) == 258
    assert hex4_of_int(12) == "000c"
    assert int_of_hex_text("0029") == 41

    # A list of byte values, for a transport that takes one.
    raw = [adb_hex_byte_at(frame, i * 2) for i in range(hex_byte_len(frame))]
    print(raw)

main()
```

| Function | Result |
|---|---|
| `adb_hex_digit_value(ch: str) -> int` | the value of one hex digit, upper or lower case |
| `adb_hex_byte_at(hex_str: str, pos: int) -> int` | the byte at a hex character offset |
| `adb_hex_to_str(hex_str: str) -> str` | the UTF-8 text encoded by the hex string |
| `hex4_of_int(n: int) -> str` | four lowercase hex digits for the low 16 bits of `n` |
| `int_of_hex_text(s: str) -> int` | the number written by a string of hex digits |
| `u32_le_hex(n: int) -> str` | the low 32 bits of `n` as four little-endian bytes |
| `u32_le_at(hex_str: str, byte_pos: int) -> int` | the little-endian 32-bit number at a byte offset |
| `hex_slice(hex_str: str, byte_start: int, byte_len: int) -> str` | a range given in bytes |
| `byte_to_hex`, `hex_byte_len`, `str_to_hex` | re-exported from `tigr-bytesutil` |

Constant: `POW2_32` (4294967296).
