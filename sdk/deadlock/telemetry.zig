const runtime = @import("runtime");

/// Combat state bits carried in `PlayerMetadata.combat_flags`.
pub const CombatFlag = enum(u32) {
    modifier_valid = 1 << 0,
    heavy_melee_charging = 1 << 1,
    parry_active = 1 << 2,
    parry_disabled = 1 << 3,
    force_can_parry = 1 << 4,
    eye_angles_valid = 1 << 5,
    stun_immune = 1 << 6,
    melee_active = 1 << 7,
    parry_success = 1 << 8,
};

/// Return whether a combat flag is present in a metadata bitset.
pub fn hasCombatFlag(flags: u32, flag: CombatFlag) bool { _ = flags; _ = flag; return undefined; }

/// Maximum ability records per actor.
pub const max_ability_telemetry: usize = 32;

/// Maximum modifier records per actor.
pub const max_modifier_telemetry: usize = 32;

/// Maximum projectile or particle records per actor.
pub const max_spell_effect_telemetry: usize = 16;

/// Maximum owned item ids per actor.
pub const max_owned_items: usize = 32;

/// Generic ability state phase. The numeric values are stable.
pub const AbilityPhase = enum(u8) {
    inactive = 0,
    cast_delay = 1,
    executing = 2,
    channeling = 3,
    toggled = 4,
    cooldown = 5,
    telegraph = 6,
    windup = 7,
    active = 8,
};

/// Flags marking which ability fields were read and are valid.
pub const AbilityTelemetryFlag = enum(u32) {
    channeling = 1 << 0,
    cast_delay = 1 << 1,
    should_execute = 1 << 2,
    toggled = 1 << 3,
    selected = 1 << 4,
    component_channeling = 1 << 5,
    component_cast_delaying = 1 << 6,
    selection_alt_mode = 1 << 7,
    target_position_valid = 1 << 8,
    target_normal_valid = 1 << 9,
    phase_end_valid = 1 << 10,
};

/// Return whether an ability telemetry flag is set.
pub fn hasAbilityTelemetryFlag(flags: u32, flag: AbilityTelemetryFlag) bool { _ = flags; _ = flag; return undefined; }

/// Ability state attached to a player.
pub const AbilityTelemetry = extern struct {
    handle: u32 = 0,
    owner_handle: u32 = 0,
    slot: u32 = 0,
    raw_state: u8 = 0,
    phase: AbilityPhase = .inactive,
    flags: u32 = 0,
    name_hash: u64 = 0,
    remaining_charges: i32 = 0,
    cooldown_start: f32 = 0,
    cooldown_end: f32 = 0,
    cast_completed_time: f32 = 0,
    channel_start_time: f32 = 0,
    cast_delay_start_time: f32 = 0,
    post_cast_delay_end_time: f32 = 0,
    charge_recharge_start: f32 = 0,
    charge_recharge_end: f32 = 0,
    selected_changed_time: f32 = 0,
    alt_cast_hold_start_time: f32 = 0,
    alt_cast_double_tap_start_time: f32 = 0,
    /// Target point in SDK world-space meters when
    /// `target_position_valid` is set.
    target_position: runtime.Vec3 = .{},
    /// Unit surface normal (dimensionless) when `target_normal_valid` is set.
    target_normal: runtime.Vec3 = .{},
    /// End of the current phase in simulation-clock seconds.
    phase_end_time: f32 = 0,
    /// Numeric ability subclass id; zero when unavailable.
    subclass_id: u32 = 0,
};

/// Flags marking which modifier fields were read and are valid.
pub const ModifierTelemetryFlag = enum(u32) {
    disabled = 1 << 0,
    caster_valid = 1 << 1,
    ability_valid = 1 << 2,
};

/// Return whether a modifier telemetry flag is set.
pub fn hasModifierTelemetryFlag(flags: u32, flag: ModifierTelemetryFlag) bool { _ = flags; _ = flag; return undefined; }

/// Modifier (buff, debuff or status) on a player. Times are simulation-clock
/// seconds, comparable with `PlayerMetadata.app_time`.
pub const ModifierTelemetry = extern struct {
    serial: u32 = 0,
    caster_handle: u32 = 0,
    ability_handle: u32 = 0,
    subclass_id: u32 = 0,
    flags: u32 = 0,
    attributes: u8 = 0,
    team: u8 = 0,
    destroy_reason: u8 = 0,
    stack_count: i16 = 0,
    max_stack_count: i16 = 0,
    last_applied_time: f32 = 0,
    /// Time the modifier was created.
    creation_time: f32 = 0,
    /// Lifetime in seconds; zero or negative for modifiers without an end.
    duration: f32 = 0,
    time_scale: f32 = 0,
};

/// Kind of spell effect attached to an actor.
pub const SpellEffectKind = enum(u8) {
    projectile = 0,
    particle = 1,
};

/// Flags marking which spell-effect fields were read and are valid.
pub const SpellEffectTelemetryFlag = enum(u32) {
    active = 1 << 0,
    owner_valid = 1 << 1,
    parent_valid = 1 << 2,
    target_valid = 1 << 3,
    effect_name_valid = 1 << 4,
    initial_kinematics_valid = 1 << 5,
    spawn_position_valid = 1 << 6,
    projectile_data_valid = 1 << 7,
    particle_data_valid = 1 << 8,
    position_valid = 1 << 9,
    velocity_valid = 1 << 10,
    create_time_valid = 1 << 11,
    simulation_time_valid = 1 << 12,
    start_time_valid = 1 << 13,
};

/// Return whether a spell-effect telemetry flag is set.
pub fn hasSpellEffectTelemetryFlag(flags: u32, flag: SpellEffectTelemetryFlag) bool { _ = flags; _ = flag; return undefined; }

/// Projectile or particle effect attached to an actor.
pub const SpellEffectTelemetry = extern struct {
    handle: u32 = 0,
    owner_handle: u32 = 0,
    parent_handle: u32 = 0,
    target_handle: u32 = 0,
    kind: SpellEffectKind = .projectile,
    flags: u32 = 0,
    name_hash: u64 = 0,
    effect_name_hash: u64 = 0,
    ability_id: u32 = 0,
    effect_ref: u64 = 0,
    /// Current effect position in SDK world-space meters.
    position: runtime.Vec3 = .{},
    /// Current linear velocity in meters per second.
    velocity: runtime.Vec3 = .{},
    /// Initial linear velocity in meters per second.
    initial_velocity: runtime.Vec3 = .{},
    /// Initial effect position in SDK world-space meters.
    initial_position: runtime.Vec3 = .{},
    /// Spawn position in SDK world-space meters.
    spawn_position: runtime.Vec3 = .{},
    create_time: f32 = 0,
    simulation_time: f32 = 0,
    start_time: f32 = 0,
    /// Current projectile speed in meters per second.
    speed: f32 = 0,
    max_lifetime: f32 = 0,
    /// Effect radius in meters.
    radius: f32 = 0,
};

/// Deterministic 64-bit FNV-1a hash of `name`.
pub fn nameHash(name: []const u8) u64 { _ = name; return undefined; }
