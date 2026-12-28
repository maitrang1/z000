pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sh-soci-hash"; pub const verb = "post"; pub const argn: usize = 2; pub const send = true;
pub const usag = "sh-soci-hash <post|stat> <titl> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Hashnode access token; set pubi";
pub const defs = [_][2][]const u8{ .{ "pubi", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://gql.hashnode.com/", .body = "{\"query\":\"mutation($i:PublishPostInput!){publishPost(input:$i){post{url}}}\",\"variables\":{\"i\":{\"title\":\"${1}\",\"contentMarkdown\":\"${2}\",\"publicationId\":\"${pubi}\",\"tags\":[]}}}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "${key}" } }, .pick = "data.publishPost.post.url" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://gql.hashnode.com/", .body = "{\"query\":\"{me{id}}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "${key}" } }, .pick = "" };
