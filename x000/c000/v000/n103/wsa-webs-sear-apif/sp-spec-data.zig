pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "wsa-webs-sear-apif"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "wsa-webs-sear-apif <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Apify API token; uses your credit";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.apify.com/v2/acts/apify~rag-web-browser/run-sync-get-dataset-items", .body = "{\"query\":\"${1}\",\"maxResults\":3}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "|metadata.title,metadata.url" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.apify.com/v2/users/me", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
