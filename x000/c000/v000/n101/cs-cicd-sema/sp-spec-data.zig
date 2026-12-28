pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cs-cicd-sema"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "cs-cicd-sema <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Semaphore API token; set orgz";
pub const defs = [_][2][]const u8{ .{ "orgz", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${orgz}.semaphoreci.com/api/v1alpha/projects", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Token ${key}" } }, .pick = "|metadata.name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${orgz}.semaphoreci.com/api/v1alpha/projects", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Token ${key}" } }, .pick = "" };
