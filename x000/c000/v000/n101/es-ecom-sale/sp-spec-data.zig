pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "es-ecom-sale"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "es-ecom-sale <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "chan", "default-channel" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${host}/graphql/", .body = "{\"query\":\"{products(first:10,channel:\\\"${chan}\\\"){edges{node{name}}}}\"}", .ctyp = "application/json", .heds = &.{}, .pick = "data.products.edges|node.name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/graphql/?query=%7Bshop%7Bname%7D%7D", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
