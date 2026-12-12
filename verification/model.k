import std;
import archive_lz4 from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var k = 0;
    for distance in 7 { for length in 4..13 { for limit in 16..20 {
        var src = str("\x04\x22\x4d\x18\x60\x40\x82\x0d\x00\x00\x00"); src.push((64 + length - 4) as u8); src.append("abcd"); src.push(distance as u8); src.append("\x00\x50xyz12\x00\x00\x00\x00");
        var out = str("!"); var f: archive_lz4::Frame[>..] = []; var p = 0; let rc = archive_lz4::expand_frame(src, limit, 1, out, f, p);
        let valid = distance >= 1 && distance <= 4 && length >= 7 && length + 9 <= limit;
        var want = str("!abcd"); if valid { for j in length { want.push("abcd"[4 - distance + j % distance]); } } want.append("xyz12");
        let ok = if valid { out[..] == want[..] && f.len == 1 && f[0].after == want.len && p == src.len } else { out.len == 1 && f.len == 0 && p <= src.len };
        law(k, valid, rc == 0, ok); k += 1;
    } } }
}
