pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fw-frau-work"; pub const verb = "chek"; pub const argn: usize = 2; pub const send = true;
pub const usag = "fw-frau-work <chek|stat> <addr> <mail> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "WorkOS secret key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.workos.com/radar/attempts", .body = "{\"ip_address\":\"${1}\",\"user_agent\":\"asms\",\"email\":\"${2}\",\"auth_method\":\"Password\",\"action\":\"sign-in\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "verdict" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.workos.com/organizations?limit=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
