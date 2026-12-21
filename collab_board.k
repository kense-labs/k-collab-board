namespace collab_board;

import std;
import .internal.collab_board_core;

struct Board {
    version:    i64    = 1,
    wip_limit:  i64    = 2,
    col_counts: i64[4] = [0; 4],
}

struct MoveOutcome {
    ok:        bool = false,
    rc:        i64  = 0,
    version:   i64  = 0,
    dst_count: i64  = 0,
}

inline fn board_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_board_column"; }
    if rc == 2 { return "stale_board_version"; }
    if rc == 3 { return "source_column_empty"; }
    return "destination_wip_limit_reached";
}

inline fn move_card(b: Board&, src_col: i64, dst_col: i64, base_ver: i64) -> MoveOutcome {
    if !collab_board_core::valid_col(src_col) || !collab_board_core::valid_col(dst_col) {
        return MoveOutcome { ok: false, rc: 1, version: b.version, dst_count: 0 };
    }
    if base_ver != b.version {
        return MoveOutcome { ok: false, rc: 2, version: b.version, dst_count: b.col_counts[dst_col] };
    }
    if b.col_counts[src_col & 3] <= 0 {
        return MoveOutcome { ok: false, rc: 3, version: b.version, dst_count: b.col_counts[dst_col & 3] };
    }
    if dst_col != src_col && b.col_counts[dst_col] >= b.wip_limit {
        return MoveOutcome { ok: false, rc: 4, version: b.version, dst_count: b.col_counts[dst_col & 3] };
    }
    if dst_col != src_col {
        b.col_counts[src_col & 3] -= 1;
        b.col_counts[dst_col & 3] += 1;
    }
    b.version += 1;
    return MoveOutcome { ok: true, rc: 0, version: b.version, dst_count: b.col_counts[dst_col] };
}
