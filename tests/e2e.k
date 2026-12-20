import std;
import collab_board from "..";

fn main() {
    var b = collab_board::Board { version: 1, wip_limit: 2, .. };
    b.col_counts[0] = 2; b.col_counts[1] = 1;
    let r = collab_board::move_card(b, 0, 1, 1);
    assert(r.ok && r.dst_count == 2 && r.version == 2);

    let full = collab_board::move_card(b, 0, 1, 2);
    assert(!full.ok && full.rc == 4 && b.col_counts[1] == 2);
    assert(collab_board::board_diagnostic(full.rc) == "destination_wip_limit_reached");

    let b1 = collab_board::move_card(b, -1, 1, 2);
    assert(!b1.ok && b1.rc == 1);
    let b2 = collab_board::move_card(b, 0, 2, 1);
    assert(!b2.ok && b2.rc == 2);
    let b3 = collab_board::move_card(b, 2, 3, 2);
    assert(!b3.ok && b3.rc == 3);
    assert(collab_board::board_diagnostic(0) == "ok");
    assert(collab_board::board_diagnostic(1) == "invalid_board_column");
    assert(collab_board::board_diagnostic(2) == "stale_board_version");
    assert(collab_board::board_diagnostic(3) == "source_column_empty");
    print("E2E OK");
}
