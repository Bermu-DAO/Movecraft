module minecraft::world;

use sui::random::{Self, Random};
use minecraft::pickaxe::{Self, Pickaxe};

public struct Mineral<phantom T> has key {
    id: UID,
    amount: u16,
}

public fun new_mineral<T>(ctx: &mut TxContext, random: &Random) {
    let mut generator = random::new_generator(random, ctx);
    let amount = generator.generate_u16_in_range(1, 4);
    let mineral = Mineral<T> {
        id: object::new(ctx),
        amount: amount,
    };
    transfer::share_object(mineral);
}

public fun mine_mineral<T, U>(mineral: &Mineral<T>, pickaxe: &mut Pickaxe<U>, ctx: &mut TxContext) {
    let amount = mineral.amount;
    let mined_mineral = Mineral<T> {
        id: object::new(ctx),
        amount,
    };
    transfer::transfer(mined_mineral, ctx.sender());
    pickaxe::use_pickaxe<U>(pickaxe);
}