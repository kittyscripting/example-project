const extension = @import("extension");
const telemetry = @import("telemetry.zig");
const AbilityTelemetry = telemetry.AbilityTelemetry;
const ModifierTelemetry = telemetry.ModifierTelemetry;
const SpellEffectTelemetry = telemetry.SpellEffectTelemetry;
const Item = @import("item.zig").Item;
const max_ability_telemetry = telemetry.max_ability_telemetry;
const max_modifier_telemetry = telemetry.max_modifier_telemetry;
const max_owned_items = telemetry.max_owned_items;
const max_spell_effect_telemetry = telemetry.max_spell_effect_telemetry;

/// Flags describing optional actor-wide telemetry values.
pub const PlayerTelemetryFlag = enum(u32) {
    /// The absolute simulation time was read.
    game_time_valid = 1 << 0,
    /// The owned-item list was read.
    inventory_valid = 1 << 1,
    /// The unsecured (haunted) souls count was read.
    unsecured_souls_valid = 1 << 2,
};

/// Return whether an actor-wide telemetry flag is set.
pub fn hasPlayerTelemetryFlag(flags: u32, flag: PlayerTelemetryFlag) bool { _ = flags; _ = flag; return undefined; }

/// Player state in `Actor.state`. Treat it as read-only; the hero's numeric
/// id is `Actor.type_id`.
pub const PlayerMetadata = extern struct {
    /// Raw team number; 2 is Hidden King and 3 is Archmother.
    team: u32,
    /// Full pawn handle, including its serial.
    pawn_handle: u32 = 0,
    /// Bitset of `CombatFlag` values.
    combat_flags: u32 = 0,
    /// Raw eye pitch from the pawn's eye-angle field, in degrees.
    eye_pitch: f32 = 0,
    /// Raw eye yaw from the pawn's eye-angle field, in degrees.
    eye_yaw: f32 = 0,
    /// Bitset of `PlayerTelemetryFlag` values.
    telemetry_flags: u32 = 0,
    /// Absolute simulation time in seconds, when the time-valid flag is set.
    game_time: f32 = 0,
    /// Clamped number of records in `abilities`.
    ability_count: u32 = 0,
    /// Clamped number of records in `modifiers`.
    modifier_count: u32 = 0,
    /// Clamped number of records in `effects`.
    effect_count: u32 = 0,
    abilities: [max_ability_telemetry]AbilityTelemetry = [_]AbilityTelemetry{.{}} ** max_ability_telemetry,
    modifiers: [max_modifier_telemetry]ModifierTelemetry = [_]ModifierTelemetry{.{}} ** max_modifier_telemetry,
    effects: [max_spell_effect_telemetry]SpellEffectTelemetry = [_]SpellEffectTelemetry{.{}} ** max_spell_effect_telemetry,
    /// Clamped number of item ids in `owned_items`.
    owned_item_count: u32 = 0,
    /// Owned shop item ids, valid when `inventory_valid` is set.
    owned_items: [max_owned_items]u32 = [_]u32{0} ** max_owned_items,
    /// Unsecured (haunted) souls carried by the player, valid when
    /// `unsecured_souls_valid` is set. Only populated for the local player and
    /// observed players.
    unsecured_souls: u32 = 0,
    /// Borrow the clamped ability records without allocating.
    pub fn abilityTelemetry(self: *const PlayerMetadata) []const AbilityTelemetry { _ = self; return undefined; }
    /// Borrow the clamped modifier records without allocating.
    pub fn modifierTelemetry(self: *const PlayerMetadata) []const ModifierTelemetry { _ = self; return undefined; }
    /// Borrow the clamped effect records without allocating.
    pub fn spellEffectTelemetry(self: *const PlayerMetadata) []const SpellEffectTelemetry { _ = self; return undefined; }
    /// Borrow the clamped owned item ids without allocating.
    pub fn ownedItemIds(self: *const PlayerMetadata) []const u32 { _ = self; return undefined; }
    /// Whether the player owns `item`. False when the inventory was not read.
    pub fn ownsItem(self: *const PlayerMetadata, item: Item) bool { _ = self; _ = item; return undefined; }
    /// Unsecured (haunted) souls carried by the player, or null when unread.
    pub fn unsecuredSouls(self: *const PlayerMetadata) ?u32 { _ = self; return undefined; }
};

/// Metadata bound to a player actor, or null when `Actor.state` is absent or
/// shorter than `PlayerMetadata`.
pub fn playerMetadata(actor: *const extension.Actor) ?*const PlayerMetadata { _ = actor; return undefined; }
