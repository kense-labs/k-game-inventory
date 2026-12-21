namespace game_inventory_core;

import std;

inline fn slots_needed(total_qty: i64, max_stack: i64) -> i64 {
    return (total_qty + max_stack - 1) / max_stack;
}
