pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ao-airq-open"; pub const verb = "find"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ao-airq-open <find|stat> <lati> <long> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "OpenAQ key from explore.openaq.org";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.openaq.org/v3/locations?coordinates=${n1},${n2}&radius=10000&limit=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-API-Key", "${key}" } }, .pick = "results|id,name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.openaq.org/v3/parameters?limit=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-API-Key", "${key}" } }, .pick = "" };
