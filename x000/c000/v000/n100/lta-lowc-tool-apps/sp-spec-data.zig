pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "lta-lowc-tool-apps"; pub const verb = "chek"; pub const argn: usize = 0; pub const send = false;
pub const usag = "lta-lowc-tool-apps <chek|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{ .{ "host", "app.appsmith.com" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${host}/api/v1/health", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/api/v1/health", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
