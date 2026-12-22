const extension = @import("extension");

/// Whether `id` belongs to this actor.
pub fn eq(id: u64) bool { _ = id; return undefined; }

pub const gun = struct {
    pub const slot: usize = 0;
    pub const kind: extension.GunKind = .standard;
    pub const aim_type: extension.AimType = .flick;
    pub const button: extension.GameButton = .primary_fire;
    pub const projectile_speed: f32 = 100.0;
};

pub const secondary_gun = struct {
    pub const slot: usize = 1;
    pub const kind: extension.GunKind = .bow;
    pub const aim_type: extension.AimType = .bow;
    pub const button: extension.GameButton = .secondary_fire;
    pub const projectile_speed: f32 = 50.0;
};

/// Third gun: a hitscan minigun on `primary_fire` while the ultimate is
/// active. The `ultimate` ability decl only tracks state.
pub const whole_hog_gun = struct {
    pub const slot: usize = 2;
    pub const kind: extension.GunKind = .standard;
    pub const aim_type: extension.AimType = .track;
    pub const button: extension.GameButton = .primary_fire;
};

pub const chain_hook = struct {
    pub const slot: usize = 0;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const ability_type: extension.AbilityType = .flick;
    pub const button: extension.GameButton = .ability1;
    pub const projectile_speed: f32 = 60.0;
    pub const max_range: f32 = 22.0;
    pub const cast_time: f32 = 0.16;
};

pub const vape = struct {
    pub const slot: usize = 1;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const button: extension.GameButton = .ability2;
};

pub const trash_compactor = struct {
    pub const slot: usize = 2;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const button: extension.GameButton = .secondary_fire;
};

pub const ultimate = struct {
    pub const slot: usize = 0;
    pub const kind: extension.AbilityKind = .charged;
    pub const ability_type: extension.AbilityType = .none;
    pub const button: extension.GameButton = .ultimate;
};
