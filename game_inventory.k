namespace game_inventory;

import std;
import .internal.game_inventory_core;

struct Inventory {
    used_slots:  i64 = 0,
    max_slots:   i64 = 4,
    weight:      i64 = 0,
    max_weight:  i64 = 50,
    total_items: i64 = 0,
}

struct AddItemResult {
    ok:         bool = false,
    rc:         i64  = 0,
    used_slots: i64  = 0,
    weight:     i64  = 0,
}

inline fn inventory_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_item_quantity_or_weight"; }
    if rc == 2 { return "inventory_weight_exceeded"; }
    if rc == 3 { return "inventory_slots_exceeded"; }
    return "unknown_error";
}

inline fn add_item(inv: Inventory&, qty: i64, unit_weight: i64, max_stack: i64) -> AddItemResult {
    if qty <= 0 || unit_weight < 0 || max_stack <= 0 {
        return AddItemResult { ok: false, rc: 1, .. };
    }
    let add_w = qty * unit_weight;
    if inv.weight + add_w > inv.max_weight {
        return AddItemResult { ok: false, rc: 2, .. };
    }
    let need_slots = game_inventory_core::slots_needed(qty, max_stack);
    if inv.used_slots + need_slots > inv.max_slots {
        return AddItemResult { ok: false, rc: 3, .. };
    }
    inv.used_slots += need_slots;
    inv.weight += add_w;
    inv.total_items += qty;
    return AddItemResult { ok: true, rc: 0, used_slots: inv.used_slots, weight: inv.weight };
}
