const extension = @import("extension");

/// Whether `id` belongs to this actor.
pub fn eq(id: u64) bool { _ = id; return undefined; }

pub const gun = struct {
    pub const slot: usize = 0;
    pub const kind: extension.GunKind = .standard;
    pub const aim_type: extension.AimType = .flick;
    pub const button: extension.GameButton = .primary_fire;
    pub const projectile_speed: f32 = 75.0;
};

pub const secondary_gun = struct {
    pub const slot: usize = 1;
    pub const kind: extension.GunKind = .standard;
    pub const aim_type: extension.AimType = .flick;
    pub const button: extension.GameButton = .secondary_fire;
    pub const projectile_speed: f32 = 75.0;
};

pub const dragons_breath_gun = struct {
    pub const slot: usize = 2;
    pub const kind: extension.GunKind = .standard;
    pub const aim_type: extension.AimType = .none;
    pub const button: extension.GameButton = .primary_fire;
    pub const projectile_speed: f32 = 35.0;
};

pub const dash = struct {
    pub const slot: usize = 0;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const button: extension.GameButton = .ability1;
    /// Travel distance of one dash.
    pub const max_range: f32 = 15.0;
    /// Health per target hit by the dash.
    pub const damage: f32 = 60.0;
};

pub const deflect = struct {
    pub const slot: usize = 1;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const button: extension.GameButton = .ability2;
};

pub const ultimate = struct {
    pub const slot: usize = 0;
    pub const kind: extension.AbilityKind = .charged;
    pub const button: extension.GameButton = .ultimate;
    pub const aoe: bool = true;
    /// Reach of one blade swing.
    pub const max_range: f32 = 5.0;
    /// Health per target hit by one blade swing.
    pub const damage: f32 = 100.0;
};
