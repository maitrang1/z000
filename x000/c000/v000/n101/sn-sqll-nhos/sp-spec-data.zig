pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sn-sqll-nhos"; pub const verb = "runz"; pub const argn: usize = 1; pub const send = true;
pub const usag = "sn-sqll-nhos <runz|stat> <json> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Nhost admin secret; set subd";
pub const defs = [_][2][]const u8{ .{ "subd", "" }, .{ "regn", "eu-central-1" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${subd}.hasura.${regn}.nhost.run/v1/graphql", .body = "^1", .ctyp = "application/json", .heds = &.{ .{ "x-hasura-admin-secret", "${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://${subd}.hasura.${regn}.nhost.run/v1/graphql", .body = "{\"query\":\"{__typename}\"}", .ctyp = "application/json", .heds = &.{ .{ "x-hasura-admin-secret", "${key}" } }, .pick = "" };
