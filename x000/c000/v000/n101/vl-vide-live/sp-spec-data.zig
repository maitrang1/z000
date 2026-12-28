pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "vl-vide-live"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "vl-vide-live <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "LiveKit API_KEY:SECRET; set host to NAME.livekit.cloud";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" } };
