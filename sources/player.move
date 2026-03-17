module minecraft::player;

use std::string::String;
use sui::dynamic_object_field as dof;

use minecraft::sword::Sword;
use minecraft::pickaxe::Pickaxe;

public struct Player has key, store {
    id: UID,
    name: String,
    health: u16,
    damage: u16,
}

public fun new_player(name: String, ctx: &mut TxContext) {
    let player = Player {
        id: object::new(ctx),
        name,
        health: 100,
        damage: 10,
    };
    transfer::public_transfer(player, ctx.sender());
}

public fun add_to_inventory<Item: key + store>(player: &mut Player, item_name: String, item: Item, ctx: &mut TxContext) {
    dof::add(&mut player.id, item_name, item);
}

public(package) fun do_damage(player: &mut Player, damage: u16) {
    player.health = player.health - damage;
}

public(package) fun heal(player: &mut Player, heal_amount: u16) {
    player.health = player.health + heal_amount;
}

public fun get_damage(player: &Player): u16 {
    player.damage
}