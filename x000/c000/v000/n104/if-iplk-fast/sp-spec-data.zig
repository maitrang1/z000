pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "if-iplk-fast"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "if-iplk-fast <find|stat> <addr> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Fastah API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://ep.api.getfastah.com/whereis/v1/json/${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "Fastah-Key", "${key}" } }, .pick = "locationData.countryName" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://ep.api.getfastah.com/whereis/v1/json/8.8.8.8", .body = "", .ctyp = "application/json", .heds = &.{ .{ "Fastah-Key", "${key}" } }, .pick = "" };
