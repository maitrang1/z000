pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "jg-jobs-grap"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "jg-jobs-grap <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.graphql.jobs/", .body = "{\"query\":\"{jobs{title,applyUrl,company{name}}}\"}", .ctyp = "application/json", .heds = &.{}, .pick = "data.jobs|title,applyUrl" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://api.graphql.jobs/", .body = "{\"query\":\"{__typename}\"}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
