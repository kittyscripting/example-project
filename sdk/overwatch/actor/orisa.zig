const extension = @import("extension");

/// Whether `id` belongs to this actor.
pub fn eq(id: u64) bool { _ = id; return undefined; }

pub const gun = struct {
    pub const slot: usize = 0;
    pub const kind: extension.GunKind = .standard;
    pub const aim_type: extension.AimType = .track;
    pub const button: extension.GameButton = .primary_fire;
    pub const projectile_speed: f32 = 100.0;
};

pub const energy_javelin_gun = struct {
    pub const slot: usize = 1;
    pub const kind: extension.GunKind = .bow;
    pub const aim_type: extension.AimType = .bow;
    pub const button: extension.GameButton = .secondary_fire;
    pub const charging: bool = true;
    pub const projectile_speed: f32 = 70.0;
    pub const projectile_gravity: f32 = 7.5;
};

pub const energy_javelin = struct {
    pub const slot: usize = 0;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const ability_type: extension.AbilityType = .flick;
    pub const button: extension.GameButton = .secondary_fire;
    pub const projectile_speed: f32 = 70.0;
    pub const projectile_gravity: f32 = 7.5;
    pub const cast_time: f32 = 0.272;
};

pub const javelin_spin = struct {
    pub const slot: usize = 1;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const button: extension.GameButton = .ability2;
};

pub const fortify = struct {
    pub const slot: usize = 2;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const button: extension.GameButton = .ability1;
};

pub const ultimate = struct {
    pub const slot: usize = 0;
    pub const kind: extension.AbilityKind = .charged;
    pub const button: extension.GameButton = .ultimate;
};
