import std;
import game_inventory from "..";

fn main() {
    var inv = game_inventory::Inventory { used_slots: 0, max_slots: 4, weight: 0, max_weight: 50, total_items: 0 };
    let r = game_inventory::add_item(inv, 7, 5, 5);
    assert(r.ok && r.used_slots == 2 && r.weight == 35);

    let e = game_inventory::add_item(inv, 5, 5, 5);
    assert(!e.ok && e.rc == 2 && inv.weight == 35);
    assert(game_inventory::inventory_diagnostic(e.rc) == "inventory_weight_exceeded");
    print("E2E OK");
}
