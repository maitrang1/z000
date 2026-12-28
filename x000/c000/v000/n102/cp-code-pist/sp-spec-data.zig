pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cp-code-pist"; pub const verb = "runz"; pub const argn: usize = 2; pub const send = false;
pub const usag = "cp-code-pist <runz|stat> <lang> <code> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .POST, .urlz = "https://emkc.org/api/v2/piston/execute", .body = "{\"language\":\"${1}\",\"version\":\"*\",\"files\":[{\"content\":\"${2}\"}]}", .ctyp = "application/json", .heds = &.{}, .pick = "run.output" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://emkc.org/api/v2/piston/runtimes", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
