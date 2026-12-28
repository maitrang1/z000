pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ak-auto-kest"; pub const verb = "runz"; pub const argn: usize = 2; pub const send = true;
pub const usag = "ak-auto-kest <runz|stat> <nspc> <flow> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Kestra USER:PASSWORD";
pub const defs = [_][2][]const u8{ .{ "base", "http://localhost:8080" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "${base}/api/v1/main/executions/${1}/${2}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "id" };
pub const stat: Call = .{ .meth = .GET, .urlz = "${base}/api/v1/main/flows/search?size=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
