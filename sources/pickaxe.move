module minecraft::pickaxe;

public struct Pickaxe<phantom T> has key, store {
    id: UID,
    durability: u16,
}

public fun new_pickaxe<T>(ctx: &mut TxContext): Pickaxe<T> {
    let pickaxe = Pickaxe<T> {
        id: object::new(ctx),
        durability: 100,
    };
    pickaxe
}

entry fun entry_new_pickaxe<T>(ctx: &mut TxContext) {
    let pickaxe = Pickaxe<T> {
        id: object::new(ctx),
        durability: 100,
    };
    transfer::public_transfer(pickaxe, ctx.sender());
}

public fun use_pickaxe<T>(pickaxe: &mut Pickaxe<T>) {
    pickaxe.durability = pickaxe.durability - 1;
}