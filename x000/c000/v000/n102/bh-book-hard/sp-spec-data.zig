pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "bh-book-hard"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "bh-book-hard <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Hardcover API token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.hardcover.app/v1/graphql", .body = "{\"query\":\"query{search(query:\\\"${1}\\\",query_type:\\\"Book\\\",per_page:5){results}}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "data.search.results" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://api.hardcover.app/v1/graphql", .body = "{\"query\":\"query{me{id}}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
