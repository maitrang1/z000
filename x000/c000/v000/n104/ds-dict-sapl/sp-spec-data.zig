pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ds-dict-sapl"; pub const verb = "chek"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ds-dict-sapl <chek|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Sapling API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.sapling.ai/api/v1/edits", .body = "{\"key\":\"${key}\",\"text\":\"${1}\",\"session_id\":\"z000\"}", .ctyp = "application/json", .heds = &.{}, .pick = "edits|sentence,replacement" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://api.sapling.ai/api/v1/edits", .body = "{\"key\":\"${key}\",\"text\":\"ok\",\"session_id\":\"z000\"}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
