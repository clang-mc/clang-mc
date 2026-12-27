#pragma once

/* Each layer owns a list of tiles. Only s.tile is visible to the fixed
   attention providers. s.item is copied on append, so later writes cannot
   mutate a previous K or V. All state is released in a single NBT operation. */
_Static_assert(HD == 32 && LAYERS == 8 && KV_TILE > 0 && MAX_POS % KV_TILE == 0, "provider layout");

static void init_tiles(void) {
    __asm__ volatile(
        "inline data modify storage tiny:kv s set value {layers:[[],[],[],[],[],[],[],[]]}" ::
            : "memory");
}

static void append_kv(int layer, const int *key, const int *value) {
    if (pos % KV_TILE == 0)
        __asm__ volatile("inline $data modify storage tiny:kv s.layers[%0] append value []"
                         :
                         : "r"(layer)
                         : "memory");
    __asm__ volatile("inline data modify storage tiny:kv s.item set value {k:[],v:[]}" ::: "memory");
    for (int j = 0; j < HD; ++j) {
        __asm__ volatile("inline $data modify storage tiny:kv s.item.k append value %0"
                         :
                         : "r"(key[j])
                         : "memory");
        __asm__ volatile("inline $data modify storage tiny:kv s.item.v append value %0"
                         :
                         : "r"(value[j])
                         : "memory");
    }
    __asm__ volatile(
        "inline $data modify storage tiny:kv s.layers[%0][-1] append from storage tiny:kv s.item"
        :
        : "r"(layer)
        : "memory");
}

static void select_tile(int layer, int index) {
    __asm__ volatile(
        "inline $data modify storage tiny:kv s.tile set from storage tiny:kv s.layers[%0][%1]"
        :
        : "r"(layer), "r"(index)
        : "memory");
}

static int query_key(int layer, int start, int t) {
    int slot = t % KV_TILE;
    if (t == start || slot == 0)
        select_tile(layer, t / KV_TILE);
    int result;
    __asm__ volatile(
        "inline $execute store result score %0 vm_regs run compute default integer tiny:key/%1"
        : "=r"(result)
        : "r"(slot)
        : "memory");
    return result;
}

static void weighted_values(int layer, int start, int *out) {
    int first = start - start % KV_TILE;
    // The first sliding-window tile can contain expired keys. Mask them out.
    for (int t = first; t < start; ++t)
        kv->score[t] = 0;
    for (int j = 0; j < HD; ++j)
        out[j] = 0;
    for (int base = first; base <= pos; base += KV_TILE) {
        int length = pos - base + 1;
        if (length > KV_TILE)
            length = KV_TILE;
        select_tile(layer, base / KV_TILE);
        bind_vector(kv->score + base, length);
        for (int j = 0; j < HD; ++j) {
            int part;
            __asm__ volatile("inline $execute store result score %0 vm_regs run compute default "
                             "integer tiny:value/%1"
                             : "=r"(part)
                             : "r"((length - 1) * HD + j)
                             : "memory");
            out[j] += part;
        }
    }
    // Round only once, after accumulating every tile.
    for (int j = 0; j < HD; ++j)
        out[j] = clip((out[j] + 16384) >> 15, 12288);
}
