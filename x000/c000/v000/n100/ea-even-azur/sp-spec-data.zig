pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ea-even-azur"; pub const verb = "send"; pub const argn: usize = 1; pub const send = true;
pub const usag = "ea-even-azur <send|stat> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Event Hubs shared access key (value only); set host, hubz";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "hubz", "" }, .{ "skn", "RootManageSharedAccessKey" }, .{ "keys", "ke-keys.txt" } };
pub const path = "/${hubz}/messages"; pub const spath = "/${hubz}"; pub const body = "{\"text\":\"${1}\"}"; pub const heds = [_][2][]const u8{};
