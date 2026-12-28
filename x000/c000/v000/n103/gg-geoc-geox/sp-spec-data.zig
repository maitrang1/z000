pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "gg-geoc-geox"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "gg-geoc-geox <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "GeoNames user name";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://secure.geonames.org/searchJSON?q=${1}&maxRows=5&username=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "geonames|name,countryName,lat,lng" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://secure.geonames.org/searchJSON?q=hanoi&maxRows=1&username=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
