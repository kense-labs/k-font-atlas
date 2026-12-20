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
    assert(font_atlas::atlas_diagnostic(0) == "ok");
    assert(font_atlas::atlas_diagnostic(1) == "invalid_glyph_or_atlas_size");
    assert(font_atlas::atlas_diagnostic(2) == "atlas_out_of_space");
    assert(font_atlas::atlas_diagnostic(99) == "unknown_error");
    var cov_s_1 = font_atlas::GlyphAtlas { width: 0, height: 32, .. };
    let cov_r_1 = font_atlas::pack_glyph(cov_s_1, 20, 12);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_a2 = font_atlas::GlyphAtlas { width: 32, height: 32, .. };
    let cov_big = font_atlas::pack_glyph(cov_a2, 64, 10);
    assert(!cov_big.ok && cov_big.rc == 2);
    print("E2E OK");
}
