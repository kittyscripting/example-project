/// Whether `id` belongs to this actor.
pub fn eq(id: u64) bool { _ = id; return undefined; }

pub const State = extern struct {
    /// Haunted / unsecured souls in this dropped bag.
    souls: u32,
};

pub fn state(actor: anytype) ?State { _ = actor; return undefined; }
