pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ga-geoc-adre"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ga-geoc-adre <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://data.geopf.fr/geocodage/search?q=${1}&limit=5", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "features|properties.label,geometry.coordinates" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://data.geopf.fr/geocodage/search?q=paris&limit=1", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
