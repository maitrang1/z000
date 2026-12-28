pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ws-weat-stor"; pub const verb = "read"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ws-weat-stor <read|stat> <lati> <long> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Stormglass API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.stormglass.io/v2/weather/point?lat=${n1}&lng=${n2}&params=airTemperature,waveHeight", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "${key}" } }, .pick = "hours|time,airTemperature.sg" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.stormglass.io/v2/weather/point?lat=58.7&lng=17.8&params=airTemperature", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "${key}" } }, .pick = "" };
