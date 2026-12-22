const extension = @import("extension");

/// Whether `id` belongs to this actor.
pub fn eq(id: u64) bool { _ = id; return undefined; }

pub const gun = struct {
    pub const slot: usize = 0;
    pub const kind: extension.GunKind = .standard;
    pub const aim_type: extension.AimType = .flick;
    pub const button: extension.GameButton = .primary_fire;
    pub const projectile_speed: f32 = 70.0;
    pub const projectile_gravity: f32 = 9.8;
    pub const projectile_launch_angle: f32 = 0.015;
};

pub const secondary_gun = struct {
    pub const slot: usize = 1;
    pub const kind: extension.GunKind = .standard;
    pub const aim_type: extension.AimType = .flick;
    pub const button: extension.GameButton = .secondary_fire;
    pub const projectile_speed: f32 = 120.0;
    pub const max_range: f32 = 20.0;
};

pub const hammer_throw = struct {
    pub const slot: usize = 0;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const ability_type: extension.AbilityType = .flick;
    pub const button: extension.GameButton = .secondary_fire;
    pub const projectile_speed: f32 = 50.0;
    pub const projectile_gravity: f32 = 17.0;
    pub const cast_time: f32 = 0.2235;
};

pub const deploy_turret = struct {
    pub const slot: usize = 1;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const button: extension.GameButton = .ability1;
};

pub const overload = struct {
    pub const slot: usize = 2;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const button: extension.GameButton = .ability2;
};

pub const ultimate = struct {
    pub const slot: usize = 0;
    pub const kind: extension.AbilityKind = .charged;
    pub const button: extension.GameButton = .ultimate;
};
