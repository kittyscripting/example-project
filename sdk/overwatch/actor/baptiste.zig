const extension = @import("extension");

/// Whether `id` belongs to this actor.
pub fn eq(id: u64) bool { _ = id; return undefined; }

pub const gun = struct {
    pub const slot: usize = 0;
    pub const kind: extension.GunKind = .standard;
    pub const aim_type: extension.AimType = .flick;
    pub const button: extension.GameButton = .primary_fire;
};

pub const secondary_gun = struct {
    pub const slot: usize = 1;
    pub const kind: extension.GunKind = .standard;
    pub const aim_type: extension.AimType = .flick;
    pub const effect_target: extension.EffectTarget = .ally;
    pub const button: extension.GameButton = .secondary_fire;
    pub const aoe: bool = true;
    pub const projectile_speed: f32 = 60.0;
    pub const projectile_gravity: f32 = 20.0;
    pub const projectile_launch_angle: f32 = 0.01;
};

pub const burst = struct {
    pub const slot: usize = 0;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const button: extension.GameButton = .ability1;
};

pub const immortality_field = struct {
    pub const slot: usize = 1;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const button: extension.GameButton = .ability2;
};

pub const ultimate = struct {
    pub const slot: usize = 0;
    pub const kind: extension.AbilityKind = .charged;
    pub const button: extension.GameButton = .ultimate;
};

pub const field_device = struct {
    /// Whether `id` belongs to this actor.
    pub fn eq(id: u64) bool { _ = id; return undefined; }
};
