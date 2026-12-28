pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pl-proj-lean"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "pl-proj-lean <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Leantime API key";
pub const defs = [_][2][]const u8{ .{ "base", "http://localhost:8080" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "${base}/api/jsonrpc", .body = "{\"jsonrpc\":\"2.0\",\"method\":\"leantime.rpc.Projects.Projects.getAll\",\"id\":\"1\"}", .ctyp = "application/json", .heds = &.{ .{ "x-api-key", "${key}" } }, .pick = "result|id,name" };
pub const stat: Call = .{ .meth = .POST, .urlz = "${base}/api/jsonrpc", .body = "{\"jsonrpc\":\"2.0\",\"method\":\"leantime.rpc.Projects.Projects.getAll\",\"id\":\"1\"}", .ctyp = "application/json", .heds = &.{ .{ "x-api-key", "${key}" } }, .pick = "" };
