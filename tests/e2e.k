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
    print("E2E OK");
}
