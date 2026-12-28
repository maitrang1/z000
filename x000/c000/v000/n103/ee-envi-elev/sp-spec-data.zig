pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ee-envi-elev"; pub const verb = "read"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ee-envi-elev <read|stat> <lati> <long> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.open-elevation.com/api/v1/lookup?locations=${n1},${n2}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "results|elevation" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.open-elevation.com/api/v1/lookup?locations=0,0", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
