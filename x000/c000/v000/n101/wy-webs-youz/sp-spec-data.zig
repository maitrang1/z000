pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "wy-webs-youz"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "wy-webs-youz <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "You.com API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.you.com/mcp", .body = "{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"tools/call\",\"params\":{\"name\":\"you-search\",\"arguments\":{\"query\":\"${1}\"}}}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" }, .{ "accept", "application/json, text/event-stream" } }, .pick = "" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://api.you.com/mcp", .body = "{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"tools/list\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" }, .{ "accept", "application/json, text/event-stream" } }, .pick = "" };
