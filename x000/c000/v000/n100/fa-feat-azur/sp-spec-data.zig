pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fa-feat-azur"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "fa-feat-azur <read|stat> <flag> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Azure access token from az account get-access-token (expires hourly); set host to NAME.azconfig.io";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${host}/kv/.appconfig.featureflag%2F${1}?api-version=1.0", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "value" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/kv?api-version=1.0&key=none", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
