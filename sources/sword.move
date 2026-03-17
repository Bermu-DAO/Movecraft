module minecraft::sword;

public struct Sword<phantom T> has key, store {
    id: UID,
    damage: u16,
    durability: u16,
}

public fun new_sword<T>(ctx: &mut TxContext): Sword<T> {
    let sword = Sword<T> {
        id: object::new(ctx),
        damage: 10,
        durability: 100,
    };
    sword
}

entry fun entry_new_sword<T>(ctx: &mut TxContext) {
    let sword = Sword<T> {
        id: object::new(ctx),
        damage: 10,
        durability: 100,
    };
    transfer::public_transfer(sword, ctx.sender());
}