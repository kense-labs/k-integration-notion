import std;
import integration_notion from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let dbs = ["0123456789abcdef0123456789abcdef", "bad"];
    let ps = [0, 50, 100, 101];
    for di in 2 {
        for pi in 4 {
            for lim in 2 {
                let st = if lim == 1 { 429 } else { 200 };
                let r = integration_notion::query_pages(dbs[di], 80, 0, ps[pi], st, 3);
                let ok_in = di == 0 && ps[pi] >= 1 && ps[pi] <= 100;
                let exp = ok_in && lim == 0;
                let post = if exp {
                    r.rc == 0 && r.returned == (if ps[pi] > 80 { 80 } else { ps[pi] }) && r.has_more == (ps[pi] < 80)
                } else if ok_in && lim == 1 {
                    r.rc == 3 && r.retry_after_sec == 3
                } else {
                    r.rc != 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
