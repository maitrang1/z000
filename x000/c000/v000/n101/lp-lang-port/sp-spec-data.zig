pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "lp-lang-port"; pub const verb = "list"; pub const argn: usize = 2; pub const send = false;
pub const usag = "lp-lang-port <list|stat> <from> <till> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Portkey admin API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.portkey.ai/v1/analytics/graphs/requests?time_of_generation_min=${1}&time_of_generation_max=${2}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-portkey-api-key", "${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.portkey.ai/v1/configs", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-portkey-api-key", "${key}" } }, .pick = "" };
