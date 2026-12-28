pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cg-cicd-gitg"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "cg-cicd-gitg <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "GitGud access token; set prid";
pub const defs = [_][2][]const u8{ .{ "prid", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://gitgud.io/api/v4/projects/${prid}/pipelines?per_page=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "PRIVATE-TOKEN", "${key}" } }, .pick = "|id,status,ref" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://gitgud.io/api/v4/projects/${prid}/pipelines?per_page=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "PRIVATE-TOKEN", "${key}" } }, .pick = "" };
