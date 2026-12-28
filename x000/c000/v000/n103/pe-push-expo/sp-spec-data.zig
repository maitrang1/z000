pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pe-push-expo"; pub const verb = "send"; pub const argn: usize = 3; pub const send = true;
pub const usag = "pe-push-expo <send|stat> <tokn> <titl> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .POST, .urlz = "https://exp.host/--/api/v2/push/send", .body = "{\"to\":\"${1}\",\"title\":\"${2}\",\"body\":\"${3}\"}", .ctyp = "application/json", .heds = &.{}, .pick = "data.status" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://exp.host/--/api/v2/push/getReceipts", .body = "{\"ids\":[\"stat\"]}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
