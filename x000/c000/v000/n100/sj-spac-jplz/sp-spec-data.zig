pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sj-spac-jplz"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "sj-spac-jplz <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://ssd-api.jpl.nasa.gov/cad.api?dist-max=0.05&limit=10", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "data" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://ssd-api.jpl.nasa.gov/cad.api?limit=1", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
