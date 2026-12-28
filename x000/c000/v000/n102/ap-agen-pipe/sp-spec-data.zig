pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ap-agen-pipe"; pub const verb = "runz"; pub const argn: usize = 1; pub const send = true;
pub const usag = "ap-agen-pipe <runz|stat> <prompt> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key; set host to your workflow endpoint";
pub const defs = [_][2][]const u8{ .{ "host", "" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${host}/", .body = "{\"prompt\":\"${1}\"}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
