const extension = @import("extension");

/// Whether `id` belongs to this actor.
pub fn eq(id: u64) bool { _ = id; return undefined; }

pub const gun = struct {
    pub const slot: usize = 0;
    pub const kind: extension.GunKind = .standard;
    pub const aim_type: extension.AimType = .track;
    pub const button: extension.GameButton = .primary_fire;
    pub const projectile_speed: f32 = 120.0;
};

pub const tracking_shot = struct {
    pub const slot: usize = 0;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const ability_type: extension.AbilityType = .flick;
    pub const button: extension.GameButton = .secondary_fire;
    pub const projectile_speed: f32 = 200.0;
    pub const cast_time: f32 = 0.352;
};

pub const tremor_charge = struct {
    pub const slot: usize = 1;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const button: extension.GameButton = .ability2;
    pub const projectile_speed: f32 = 45.0;
    pub const projectile_gravity: f32 = 20.0;
    pub const projectile_launch_angle: f32 = 0.05;
};

pub const anchor_drone = struct {
    pub const slot: usize = 2;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const button: extension.GameButton = .ability1;
};
