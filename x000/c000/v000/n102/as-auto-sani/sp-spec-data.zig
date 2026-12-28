pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "as-auto-sani"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "as-auto-sani <read|stat> <docz> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Sanity API token; set prjc";
pub const defs = [_][2][]const u8{ .{ "prjc", "" }, .{ "dset", "production" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${prjc}.api.sanity.io/v2025-02-19/data/doc/${dset}/${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "documents" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${prjc}.api.sanity.io/v2025-02-19/data/query/${dset}?query=count%28%2A%29", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
