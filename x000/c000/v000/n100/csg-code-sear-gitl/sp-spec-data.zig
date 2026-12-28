pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "csg-code-sear-gitl"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "csg-code-sear-gitl <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "GitLab token from gitlab.com preferences";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://gitlab.com/api/v4/search?scope=projects&search=${1}&per_page=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "PRIVATE-TOKEN", "${key}" } }, .pick = "|id,path_with_namespace" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://gitlab.com/api/v4/user", .body = "", .ctyp = "application/json", .heds = &.{ .{ "PRIVATE-TOKEN", "${key}" } }, .pick = "" };
