namespace font_atlas;

import std;
import .internal.font_atlas_core;

struct GlyphAtlas {
    width:  i64 = 128,
    height: i64 = 128,
    cur_x:  i64 = 0,
    cur_y:  i64 = 0,
    row_h:  i64 = 0,
    packed: i64 = 0,
}

struct PackResult {
    ok:      bool = false,
    rc:      i64  = 0,
    x:       i64  = 0,
    y:       i64  = 0,
    wrapped: bool = false,
}

inline fn atlas_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_glyph_or_atlas_size"; }
    if rc == 2 { return "atlas_out_of_space"; }
    return "unknown_error";
}

inline fn pack_glyph(atlas: GlyphAtlas&, gw: i64, gh: i64) -> PackResult {
    if atlas.width <= 0 || atlas.height <= 0 || gw <= 0 || gh <= 0 {
        return PackResult { ok: false, rc: 1, .. };
    }
    if gw > atlas.width || gh > atlas.height {
        return PackResult { ok: false, rc: 2, .. };
    }
    var nx = atlas.cur_x;
    var ny = atlas.cur_y;
    var wrapped = false;
    if atlas.cur_x + gw > atlas.width {
        nx = 0;
        ny = atlas.cur_y + atlas.row_h;
        wrapped = true;
    }
    if ny + gh > atlas.height {
        return PackResult { ok: false, rc: 2, .. };
    }
    let rx = nx;
    let ry = ny;
    atlas.cur_x = nx + gw;
    atlas.cur_y = ny;
    atlas.row_h = if wrapped { gh } else { font_atlas_core::max_i64(atlas.row_h, gh) };
    atlas.packed += 1;
    return PackResult { ok: true, rc: 0, x: rx, y: ry, wrapped: wrapped };
}
