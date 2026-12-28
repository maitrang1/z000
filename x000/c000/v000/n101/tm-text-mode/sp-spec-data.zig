pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tm-text-mode"; pub const verb = "rank"; pub const argn: usize = 2; pub const send = false;
pub const usag = "tm-text-mode <rank|stat> <qery> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "ModelScope access token";
pub const defs = [_][2][]const u8{ .{ "modl", "BAAI/bge-reranker-v2-m3" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api-inference.modelscope.cn/v1/rerank", .body = "{\"model\":\"${modl}\",\"query\":\"${1}\",\"documents\":[\"${2}\"]}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api-inference.modelscope.cn/v1/models", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
