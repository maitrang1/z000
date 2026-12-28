pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pa-pers-astr"; pub const verb = "read"; pub const argn: usize = 6; pub const send = false;
pub const usag = "pa-pers-astr <read|stat> <year> <mont> <date> <lati> <long> <zone> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Free Astrology API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://json.freeastrologyapi.com/planets", .body = "{\"year\":${n1},\"month\":${n2},\"date\":${n3},\"hours\":12,\"minutes\":0,\"seconds\":0,\"latitude\":${n4},\"longitude\":${n5},\"timezone\":${n6},\"settings\":{\"observation_point\":\"topocentric\",\"ayanamsha\":\"lahiri\"}}", .ctyp = "application/json", .heds = &.{ .{ "x-api-key", "${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://json.freeastrologyapi.com/planets", .body = "{\"year\":2000,\"month\":1,\"date\":1,\"hours\":12,\"minutes\":0,\"seconds\":0,\"latitude\":0,\"longitude\":0,\"timezone\":0,\"settings\":{\"observation_point\":\"topocentric\",\"ayanamsha\":\"lahiri\"}}", .ctyp = "application/json", .heds = &.{ .{ "x-api-key", "${key}" } }, .pick = "" };
