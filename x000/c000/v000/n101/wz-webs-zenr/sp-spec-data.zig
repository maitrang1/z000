pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "wz-webs-zenr"; pub const verb = "pull"; pub const argn: usize = 1; pub const send = false;
pub const usag = "wz-webs-zenr <pull|stat> <link> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "ZenRows API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.zenrows.com/v1/?apikey=${key}&url=${1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.zenrows.com/v1/subscriptions/self/details?apikey=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
