const extension = @import("extension");

/// Whether `id` belongs to this actor.
pub fn eq(id: u64) bool { _ = id; return undefined; }

pub const gun = struct {
    pub const slot: usize = 0;
    pub const kind: extension.GunKind = .bow;
    pub const aim_type: extension.AimType = .bow;
    pub const button: extension.GameButton = .primary_fire;
    pub const charging: bool = true;
    pub const damage: f32 = 125.0;
};

pub const stormarrow_gun = struct {
    pub const slot: usize = 1;
    pub const kind: extension.GunKind = .standard;
    pub const aim_type: extension.AimType = .track;
    pub const button: extension.GameButton = .primary_fire;
    pub const projectile_speed: f32 = 140.0;
    pub const projectile_gravity: f32 = 9.8;
    pub const damage: f32 = 75.0;
};

pub const stormarrow = struct {
    pub const slot: usize = 0;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const ability_type: extension.AbilityType = .flick;
    pub const button: extension.GameButton = .ability2;
    pub const projectile_speed: f32 = 140.0;
    pub const projectile_gravity: f32 = 9.8;
    pub const damage: f32 = 75.0;
};

pub const sonic_arrow = struct {
    pub const slot: usize = 1;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const button: extension.GameButton = .ability1;
};

pub const ultimate = struct {
    pub const slot: usize = 0;
    pub const kind: extension.AbilityKind = .charged;
    pub const button: extension.GameButton = .ultimate;
    pub const damage: f32 = 125.0;
};
