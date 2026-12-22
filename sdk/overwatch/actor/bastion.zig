const extension = @import("extension");

/// Whether `id` belongs to this actor.
pub fn eq(id: u64) bool { _ = id; return undefined; }

pub const gun = struct {
    pub const slot: usize = 0;
    pub const kind: extension.GunKind = .standard;
    pub const aim_type: extension.AimType = .track;
    pub const button: extension.GameButton = .primary_fire;
};

pub const sentry_gun = struct {
    pub const slot: usize = 1;
    pub const kind: extension.GunKind = .standard;
    pub const aim_type: extension.AimType = .track;
    pub const button: extension.GameButton = .primary_fire;
};

pub const secondary_gun = struct {
    pub const slot: usize = 2;
    pub const kind: extension.GunKind = .standard;
    pub const aim_type: extension.AimType = .flick;
    pub const button: extension.GameButton = .secondary_fire;
    pub const aoe: bool = true;
    pub const projectile_speed: f32 = 40.0;
    pub const projectile_gravity: f32 = 9.8;
    pub const projectile_launch_angle: f32 = 0.04;
};

pub const reconfigure = struct {
    pub const slot: usize = 0;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const button: extension.GameButton = .ability1;
};

pub const a36_tactical_grenade = struct {
    pub const slot: usize = 1;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const button: extension.GameButton = .ability2;
    pub const projectile_speed: f32 = 40.0;
    pub const projectile_gravity: f32 = 9.8;
    pub const projectile_launch_angle: f32 = 0.04;
};

pub const ultimate = struct {
    pub const slot: usize = 0;
    pub const kind: extension.AbilityKind = .charged;
    pub const button: extension.GameButton = .ultimate;
};

pub const artillery = struct {
    /// Whether `id` belongs to this actor.
    pub fn eq(id: u64) bool { _ = id; return undefined; }
};
