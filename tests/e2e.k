import std;
import game_inventory from "..";

fn main() {
    var inv = game_inventory::Inventory { used_slots: 0, max_slots: 4, weight: 0, max_weight: 50, total_items: 0 };
    let r = game_inventory::add_item(inv, 7, 5, 5);
    assert(r.ok && r.used_slots == 2 && r.weight == 35);

    let e = game_inventory::add_item(inv, 5, 5, 5);
    assert(!e.ok && e.rc == 2 && inv.weight == 35);
    assert(game_inventory::inventory_diagnostic(e.rc) == "inventory_weight_exceeded");
    assert(game_inventory::inventory_diagnostic(0) == "ok");
    assert(game_inventory::inventory_diagnostic(1) == "invalid_item_quantity_or_weight");
    assert(game_inventory::inventory_diagnostic(2) == "inventory_weight_exceeded");
    assert(game_inventory::inventory_diagnostic(3) == "inventory_slots_exceeded");
    assert(game_inventory::inventory_diagnostic(99) == "unknown_error");
    var cov_sp_1 = game_inventory::Inventory { used_slots: 0, max_slots: 4, weight: 0, max_weight: 50, total_items: 0 };
    let cov_r_1 = game_inventory::add_item(cov_sp_1, 0, 5, 5);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_is = game_inventory::Inventory { used_slots: 3, max_slots: 4, weight: 0, max_weight: 100, total_items: 0 };
    let cov_e3 = game_inventory::add_item(cov_is, 10, 1, 5);
    assert(!cov_e3.ok && cov_e3.rc == 3);
    print("E2E OK");
}
