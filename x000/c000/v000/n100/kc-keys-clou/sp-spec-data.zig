pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "kc-keys-clou"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "kc-keys-clou <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Cloudflare API token from dash.cloudflare.com";
pub const defs = [_][2][]const u8{ .{ "accn", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.cloudflare.com/client/v4/accounts/${accn}/workers/durable_objects/namespaces", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "result|id,name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.cloudflare.com/client/v4/user/tokens/verify", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
