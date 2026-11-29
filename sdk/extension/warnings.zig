pub const Options = struct {
    /// Seconds the warning must hold continuously before rendering.
    grace_secs: u16 = 0,
    /// Only show while in a match; cleared automatically outside simulation.
    in_simulation_only: bool = false,
};

/// Raise or refresh a warning identified by `key`. Repeated calls with the
/// same `key` update the existing slot in place.
pub fn raise(key: []const u8, message: []const u8, options: Options) void { _ = key; _ = message; _ = options; }

/// Immediately clear the warning identified by `key`.
pub fn clear(key: []const u8) void { _ = key; }
