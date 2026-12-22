const extension = @import("extension");

/// Whether `id` belongs to this actor.
pub fn eq(id: u64) bool { _ = id; return undefined; }

pub const gun = struct {
    pub const slot: usize = 0;
    pub const kind: extension.GunKind = .standard;
    pub const aim_type: extension.AimType = .track;
    pub const button: extension.GameButton = .primary_fire;
    pub const projectile_speed: f32 = 125.0;
};

pub const arrow = struct {
    pub const slot: usize = 1;
    pub const kind: extension.GunKind = .scoped;
    pub const aim_type: extension.AimType = .flick;
    pub const button: extension.GameButton = .primary_fire;
    pub const projectile_speed: f32 = 125.0;
};

pub const quick_dash = struct {
    pub const slot: usize = 0;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const button: extension.GameButton = .ability1;
};

pub const updraft = struct {
    pub const slot: usize = 1;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const button: extension.GameButton = .ability2;
};

pub const ultimate = struct {
    pub const slot: usize = 0;
    pub const kind: extension.AbilityKind = .charged;
    pub const ability_type: extension.AbilityType = .flick;
    pub const button: extension.GameButton = .ultimate;
    pub const aoe: bool = true;
    pub const projectile_speed: f32 = 70.0;
    pub const cast_time: f32 = 0.65;
};
