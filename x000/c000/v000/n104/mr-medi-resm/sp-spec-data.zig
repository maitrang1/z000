pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mr-medi-resm"; pub const verb = "shri"; pub const argn: usize = 1; pub const send = false;
pub const usag = "mr-medi-resm <shri|stat> <link> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.resmush.it/ws.php?img=${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "user-agent", "z000-client" }, .{ "referer", "https://localhost/" } }, .pick = "dest" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.resmush.it/ws.php?img=https%3A%2F%2Fresmush.it%2Fassets%2Fimages%2Flogo.png", .body = "", .ctyp = "application/json", .heds = &.{ .{ "user-agent", "z000-client" }, .{ "referer", "https://localhost/" } }, .pick = "" };
