pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ck-code-kall"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ck-code-kall <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Kallithea API key";
pub const defs = [_][2][]const u8{ .{ "base", "http://localhost:5000" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "${base}/_admin/api", .body = "{\"id\":1,\"api_key\":\"${key}\",\"method\":\"get_repos\",\"args\":{}}", .ctyp = "application/json", .heds = &.{}, .pick = "result|repo_name" };
pub const stat: Call = .{ .meth = .POST, .urlz = "${base}/_admin/api", .body = "{\"id\":1,\"api_key\":\"${key}\",\"method\":\"get_repos\",\"args\":{}}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
