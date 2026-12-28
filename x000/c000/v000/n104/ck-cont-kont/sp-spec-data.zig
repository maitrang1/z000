pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ck-cont-kont"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ck-cont-kont <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key; set envi to the environment id";
pub const defs = [_][2][]const u8{ .{ "envi", "" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://deliver.kontent.ai/${envi}/items?limit=20", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "items|system.codename,system.name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://deliver.kontent.ai/${envi}/items?limit=20", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
