pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "lc-lang-clou"; pub const verb = "askz"; pub const argn: usize = 1; pub const send = false;
pub const usag = "lc-lang-clou <askz|stat> <prompt> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Cloudflare API token from dash.cloudflare.com";
pub const defs = [_][2][]const u8{ .{ "accn", "" }, .{ "modl", "@cf/meta/llama-3.1-8b-instruct" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.cloudflare.com/client/v4/accounts/${accn}/ai/run/${modl}", .body = "{\"messages\":[{\"role\":\"user\",\"content\":\"${1}\"}]}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "result.response" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.cloudflare.com/client/v4/user/tokens/verify", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
