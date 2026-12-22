//! 27 — player items
//!
//! Reads each enemy player's `PlayerMetadata` from `Actor.state` and lists the
//! shop items they own with the `item` catalog: name, tier, slot and cost. A
//! tag above each enemy marks Rebuttal and the total item cost. Item ids the
//! catalog does not list still show as raw hex.

const sdk = @import("sdk");
const app = @import("deadlock");

const Settings = sdk.Settings("Player Items", struct {
    enabled: bool = true,
    show_panel: bool = true,
    show_tags: bool = true,
    max_distance: f32 = 80.0,
    weapon_color: u32 = 0xFFFFA64D,
    vitality_color: u32 = 0xFF7BD88F,
    spirit_color: u32 = 0xFFC48AFF,
    flagged_color: u32 = 0xFFFF5050,
}, .{
    .enabled = .{ .display_name = "Enabled" },
    .show_panel = .{ .display_name = "Item Panel" },
    .show_tags = .{ .display_name = "Tags Above Enemies" },
    .max_distance = .{ .display_name = "Tag Distance (m)", .control = "slider", .min = 10.0, .max = 200.0 },
    .weapon_color = .{ .display_name = "Weapon Color", .control = "color" },
    .vitality_color = .{ .display_name = "Vitality Color", .control = "color" },
    .spirit_color = .{ .display_name = "Spirit Color", .control = "color" },
    .flagged_color = .{ .display_name = "Rebuttal Color", .control = "color" },
});

/// Color settings are `0xAARRGGBB`; draw calls take `0xAABBGGRR`.
fn drawColor(argb: u32) i32 {
    return @bitCast(sdk.util.argbToHost(argb));
}

fn slotColor(slot: app.item.Slot) i32 {
    return drawColor(switch (slot) {
        .weapon => Settings.data.weapon_color,
        .vitality => Settings.data.vitality_color,
        .spirit => Settings.data.spirit_color,
    });
}

/// Sum of the listed shop prices of every owned item.
fn itemCost(metadata: *const app.PlayerMetadata) u32 {
    var total: u32 = 0;
    for (metadata.ownedItemIds()) |id| {
        const entry = app.item.info(@enumFromInt(id)) orelse continue;
        total += entry.cost;
    }
    return total;
}

export fn onFrame(_: f32, _: i32) void {
    if (!Settings.data.enabled or !sdk.camera.active()) return;
    const me = sdk.localActor() orelse return;
    const avatar = me.avatar orelse return;

    var y: f32 = 120.0;
    const line_height: f32 = 14.0;

    for (sdk.actors()) |*actor| {
        if (actor.team != .enemy) continue;
        // Only players carry `PlayerMetadata`; minions and objectives return null.
        const metadata = app.playerMetadata(actor) orelse continue;
        if (!app.hasPlayerTelemetryFlag(metadata.telemetry_flags, .inventory_valid)) continue;

        const rebuttal = metadata.ownsItem(.rebuttal);

        if (Settings.data.show_tags and
            avatar.transform.position.dist(actor.transform.position) <= Settings.data.max_distance)
        {
            if (sdk.camera.w2s(actor.transform.position)) |screen| {
                const color = if (rebuttal) drawColor(Settings.data.flagged_color) else sdk.rgba(230, 230, 230, 255);
                sdk.render.drawTextCenteredFmt("{d} items  {d} souls{s}", .{
                    metadata.ownedItemIds().len,
                    itemCost(metadata),
                    if (rebuttal) "  REBUTTAL" else "",
                }, screen.x, screen.y - 28.0, 11.0, color);
            }
        }

        if (!Settings.data.show_panel) continue;
        sdk.render.drawTextFmt("enemy {d}  ({d} souls)", .{
            actor.id,
            itemCost(metadata),
        }, 20.0, y, 12.0, sdk.rgba(255, 255, 255, 255));
        y += line_height;
        for (metadata.ownedItemIds()) |id| {
            if (app.item.info(@enumFromInt(id))) |entry| {
                sdk.render.drawTextFmt("  T{d} {s}", .{ entry.tier, entry.name }, 20.0, y, 11.0, slotColor(entry.slot));
            } else {
                sdk.render.drawTextFmt("  unknown 0x{x:0>8}", .{id}, 20.0, y, 11.0, sdk.rgba(160, 160, 160, 255));
            }
            y += line_height;
        }
        y += line_height / 2.0;
    }
}
