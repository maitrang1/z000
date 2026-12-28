pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "gj-geoc-jawg"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "gj-geoc-jawg <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Jawg access token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.jawg.io/places/v1/search?text=${1}&size=5&access-token=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "features|properties.label,geometry.coordinates" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.jawg.io/places/v1/search?text=paris&size=1&access-token=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
