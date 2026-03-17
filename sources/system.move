module minecraft::system;

public struct SystemCap has key {
    id: UID,
}

fun init(ctx: &mut TxContext) {
    let cap = SystemCap {
        id: object::new(ctx)
    };
    transfer::transfer(cap, ctx.sender());
}