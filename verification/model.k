import std;
import game_inventory from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let qtys: i64[4] = [0, 3, 6, 12];
    let uws:  i64[2] = [2, 10];
    for qi in 0..4 {
        for wi in 0..2 {
            let qty = qtys[qi];
            let uw = uws[wi];
            var inv = game_inventory::Inventory { used_slots: 1, max_slots: 3, weight: 10, max_weight: 50, total_items: 1 };
            let res = game_inventory::add_item(inv, qty, uw, 5);
            let need_s = if qty > 0 { (qty + 4) / 5 } else { 0 };
            let exp = (qty > 0) && (10 + qty * uw <= 50) && (1 + need_s <= 3);
            let post = if exp {
                res.rc == 0 && res.weight == 10 + qty * uw && res.used_slots == 1 + need_s
            } else {
                res.rc > 0 && inv.weight == 10 && inv.used_slots == 1
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
