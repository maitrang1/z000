pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sj-spac-jplh"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "sj-spac-jplh <read|stat> <body> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://ssd.jpl.nasa.gov/api/horizons.api?format=text&COMMAND=%27${1}%27&OBJ_DATA=YES&MAKE_EPHEM=NO", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://ssd.jpl.nasa.gov/api/horizons.api?format=text&COMMAND=%27399%27&MAKE_EPHEM=NO", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
