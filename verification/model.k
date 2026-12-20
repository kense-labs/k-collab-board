import std;
import collab_board from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let vers:     const i64[2] = [1, 2];
    let dst_cnts: const i64[4] = [0, 1, 2, 3];
    let src_cnts: const i64[2] = [0, 1];
    for vi in 0..2 {
        for di in 0..4 {
            for si in 0..2 {
                var b = collab_board::Board { version: 2, wip_limit: 2, .. };
                b.col_counts[0] = src_cnts[si];
                b.col_counts[1] = dst_cnts[di];
                let exp = vers[vi] == 2 && src_cnts[si] > 0 && dst_cnts[di] < 2;
                let r = collab_board::move_card(b, 0, 1, vers[vi]);
                let post = if exp {
                    r.rc == 0 && b.col_counts[1] == dst_cnts[di] + 1 && b.version == 3
                } else {
                    r.rc > 0 && b.col_counts[1] == dst_cnts[di] && b.version == 2
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
