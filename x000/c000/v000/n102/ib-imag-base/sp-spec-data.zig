pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ib-imag-base"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ib-imag-base <read|stat> <file> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Base64.ai key as EMAIL:KEY";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://base64.ai/api/scan", .body = "{\"image\":\"data:image/jpeg;base64,${f1}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "ApiKey ${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://base64.ai/api/auth/user", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "ApiKey ${key}" } }, .pick = "" };
