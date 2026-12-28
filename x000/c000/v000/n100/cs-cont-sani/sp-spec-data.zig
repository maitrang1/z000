pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cs-cont-sani"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "cs-cont-sani <find|stat> <groq> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Sanity API token from sanity.io/manage";
pub const defs = [_][2][]const u8{ .{ "prjc", "" }, .{ "dset", "production" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${prjc}.api.sanity.io/v2025-02-19/data/query/${dset}?query=${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "result" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${prjc}.api.sanity.io/v2025-02-19/data/query/${dset}?query=count%28%2A%29", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
