pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "am-auto-make"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "am-auto-make <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Make API token from your profile";
pub const defs = [_][2][]const u8{ .{ "zone", "eu1" }, .{ "team", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${zone}.make.com/api/v2/scenarios?teamId=${team}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Token ${key}" } }, .pick = "scenarios|id,name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${zone}.make.com/api/v2/users/me", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Token ${key}" } }, .pick = "" };
