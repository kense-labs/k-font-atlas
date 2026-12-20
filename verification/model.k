import std;
import font_atlas from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cx_i in 0..3 {
        for cy_i in 0..2 {
            for gw_i in 0..3 {
                for gh_i in 0..2 {
                    let cx = cx_i * 15;
                    let cy = cy_i * 16;
                    let gw = if gw_i == 0 { 0 } else if gw_i == 1 { 12 } else { 24 };
                    let gh = if gh_i == 0 { 10 } else { 20 };
                    var a = font_atlas::GlyphAtlas { width: 32, height: 32, cur_x: cx, cur_y: cy, row_h: 12, packed: 0 };
                    let wr = cx + gw > 32;
                    let nx = if wr { 0 } else { cx };
                    let ny = if wr { cy + 12 } else { cy };
                    let exp = gw > 0 && gh > 0 && gw <= 32 && ny + gh <= 32;
                    let r = font_atlas::pack_glyph(a, gw, gh);
                    let post = if exp {
                        r.rc == 0 && r.x == nx && r.y == ny && r.wrapped == wr && r.x + gw <= 32 && r.y + gh <= 32
                    } else {
                        r.rc > 0 && a.packed == 0
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
