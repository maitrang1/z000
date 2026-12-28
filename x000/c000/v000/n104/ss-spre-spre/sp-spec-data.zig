pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ss-spre-spre"; pub const verb = "read"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ss-spre-spre <read|stat> <shet> <rang> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "SpreadAPI token; set sbid";
pub const defs = [_][2][]const u8{ .{ "sbid", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.spreadapi.com/v1/spreadsheets/${sbid}/sheets/${1}/ranges/${2}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.spreadapi.com/v1/spreadsheets/${sbid}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
