pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "gz-geoc-zipp"; pub const verb = "find"; pub const argn: usize = 2; pub const send = false;
pub const usag = "gz-geoc-zipp <find|stat> <ctry> <code> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.zippopotam.us/${1}/${2}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "places|place name,state" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.zippopotam.us/us/90210", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
