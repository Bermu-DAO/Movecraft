module minecraft::mob;

use minecraft::system::SystemCap;
use minecraft::player::{Self, Player};
use sui::random::{Self, Random};

public struct Mob<phantom T> has key, store {
    id: UID,
    health: u16,
    damage: u16,
}

public struct Zombie has drop {}

public struct Skeleton has drop {}

public fun new_mob<T>(cap: &SystemCap, ctx: &mut TxContext) {
    let mob = Mob<T> {
        id: object::new(ctx),
        health: 50,
        damage: 5,
    };
    transfer::public_share_object(mob);
}

public fun fight<T>(attacker:  &mut Player, random: &Random, defender: &mut Mob<T>, ctx: &mut TxContext) {
    let mut generator = random::new_generator(random, ctx);
    let win = generator.generate_u8_in_range(0, 2);
    if (win == 1) {
        defender.health = defender.health - player::get_damage(attacker);
    } else {
        player::do_damage(attacker, defender.damage);
    }
}