pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ws-wsok-scal"; pub const verb = "send"; pub const argn: usize = 2; pub const send = true;
pub const usag = "ws-wsok-scal <send|stat> <room> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Scaledrone CHANNEL_ID:SECRET; set chan";
pub const defs = [_][2][]const u8{ .{ "chan", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api2.scaledrone.com/${chan}/${1}/publish", .body = "{\"text\":\"${2}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api2.scaledrone.com/${chan}/stats", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
