pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mm-musi-musi"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "mm-musi-musi <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://musicbrainz.org/ws/2/artist?query=${1}&fmt=json&limit=10", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "artists|id,name,country" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://musicbrainz.org/ws/2/artist?query=abba&fmt=json&limit=1", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
