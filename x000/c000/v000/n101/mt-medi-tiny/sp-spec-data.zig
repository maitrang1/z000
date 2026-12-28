pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mt-medi-tiny"; pub const verb = "shrk"; pub const argn: usize = 1; pub const send = false;
pub const usag = "mt-medi-tiny <shrk|stat> <file> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "TinyPNG key as api:KEY";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.tinify.com/shrink", .body = "@1", .ctyp = "application/octet-stream", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "output.url" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.tinify.com/keys", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
