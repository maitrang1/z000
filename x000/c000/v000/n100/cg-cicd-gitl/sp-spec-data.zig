pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cg-cicd-gitl"; pub const verb = "list"; pub const argn: usize = 1; pub const send = false;
pub const usag = "cg-cicd-gitl <list|stat> <proj> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "GitLab token from gitlab.com preferences";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://gitlab.com/api/v4/projects/${1}/pipelines", .body = "", .ctyp = "application/json", .heds = &.{ .{ "PRIVATE-TOKEN", "${key}" } }, .pick = "|id,status,ref" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://gitlab.com/api/v4/user", .body = "", .ctyp = "application/json", .heds = &.{ .{ "PRIVATE-TOKEN", "${key}" } }, .pick = "" };
