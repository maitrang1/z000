pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "csf-code-sear-fire"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "csf-code-sear-fire <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Firecrawl API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.firecrawl.dev/v2/search", .body = "{\"query\":\"${1}\",\"limit\":5,\"categories\":[\"github\"]}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "data.web|title,url" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.firecrawl.dev/v2/team/credit-usage", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
