namespace integration_notion_core;
import std;

inline fn valid_hex32(s: const u8[:]) -> bool {
    var hex_cnt: i64 = 0;
    for i in s.len {
        let c = s[i];
        if c == 45 {
            // allow UUID hyphens
        } else if (c >= 48 && c <= 57) || (c >= 97 && c <= 102) || (c >= 65 && c <= 70) {
            hex_cnt += 1;
        } else {
            return false;
        }
    }
    return hex_cnt == 32;
}
