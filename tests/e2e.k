import std;
import font_atlas from "..";

fn main() {
    var a = font_atlas::GlyphAtlas { width: 32, height: 32, .. };
    let r1 = font_atlas::pack_glyph(a, 20, 12);
    let r2 = font_atlas::pack_glyph(a, 20, 12);
    assert(r1.ok && r1.x == 0 && r1.y == 0 && r2.ok && r2.wrapped && r2.x == 0 && r2.y == 12);

    let full = font_atlas::pack_glyph(a, 20, 12);
    assert(!full.ok && full.rc == 2 && a.packed == 2);
    assert(font_atlas::atlas_diagnostic(full.rc) == "atlas_out_of_space");
    print("E2E OK");
}
