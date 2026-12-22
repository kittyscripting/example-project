/// Whether `id` belongs to this actor.
pub fn eq(id: u64) bool { _ = id; return undefined; }

pub const Timing = extern struct {
    /// SDK tick time when the position and activation window were sampled.
    sampled_at: f32,
    /// Seconds from the sample until projectile impacts can collect the orb.
    ready_in: f32,
    /// Seconds from the sample until the collection window closes.
    expires_in: f32,
};

pub fn timing(actor: anytype) ?Timing { _ = actor; return undefined; }
