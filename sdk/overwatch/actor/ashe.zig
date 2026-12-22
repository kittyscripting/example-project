const extension = @import("extension");

/// Whether `id` belongs to this actor.
pub fn eq(id: u64) bool { _ = id; return undefined; }

pub const gun = struct {
    pub const slot: usize = 0;
    pub const kind: extension.GunKind = .standard;
    pub const aim_type: extension.AimType = .flick;
    pub const button: extension.GameButton = .primary_fire;
    pub const owned_target_def: u64 = 0x400000000002533;
};

pub const scoped_gun = struct {
    pub const slot: usize = 1;
    pub const kind: extension.GunKind = .scoped;
    pub const aim_type: extension.AimType = .flick;
    pub const button: extension.GameButton = .primary_fire;
    pub const owned_target_def: u64 = 0x400000000002533;
};

pub const coach_gun = struct {
    pub const slot: usize = 0;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const button: extension.GameButton = .ability1;
};

pub const dynamite = struct {
    pub const slot: usize = 1;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const button: extension.GameButton = .ability2;
    pub const projectile_speed: f32 = 25.0;
    pub const projectile_gravity: f32 = 8.0;
    pub const projectile_launch_angle: f32 = 0.07;
};

pub const ultimate = struct {
    pub const slot: usize = 0;
    pub const kind: extension.AbilityKind = .charged;
    pub const button: extension.GameButton = .ultimate;
};
