const extension = @import("extension");

/// Whether `id` belongs to this actor.
pub fn eq(id: u64) bool { _ = id; return undefined; }

pub const gun = struct {
    pub const slot: usize = 0;
    pub const kind: extension.GunKind = .standard;
    pub const aim_type: extension.AimType = .track;
    pub const button: extension.GameButton = .primary_fire;
};

pub const blaster_gun = struct {
    pub const slot: usize = 1;
    pub const kind: extension.GunKind = .standard;
    pub const aim_type: extension.AimType = .track;
    pub const button: extension.GameButton = .primary_fire;
    pub const projectile_speed: f32 = 50.0;
};

pub const matrix = struct {
    pub const slot: usize = 0;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const button: extension.GameButton = .secondary_fire;
};

pub const boosters = struct {
    pub const slot: usize = 1;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const button: extension.GameButton = .ability1;
};

pub const micro_missiles = struct {
    pub const slot: usize = 2;
    pub const kind: extension.AbilityKind = .cooldown;
    pub const button: extension.GameButton = .ability2;
};

pub const ultimate = struct {
    pub const slot: usize = 0;
    pub const kind: extension.AbilityKind = .charged;
    pub const button: extension.GameButton = .ultimate;
};

pub const hanasong = struct {
    pub const charged_shot_gun = struct {
        pub const slot: usize = 0;
        pub const kind: extension.GunKind = .bow;
        pub const aim_type: extension.AimType = .none;
        pub const button: extension.GameButton = .secondary_fire;
        pub const charging: bool = true;
        pub const projectile_speed: f32 = 80.0;
    };
    pub const light_gun = struct {
        pub const slot: usize = 1;
        pub const kind: extension.GunKind = .standard;
        pub const aim_type: extension.AimType = .track;
        pub const button: extension.GameButton = .primary_fire;
        pub const projectile_speed: f32 = 50.0;
    };
    /// Whether `id` belongs to this actor.
    pub fn eq(id: u64) bool { _ = id; return undefined; }
};
