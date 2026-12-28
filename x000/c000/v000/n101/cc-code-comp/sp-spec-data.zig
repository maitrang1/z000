pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cc-code-comp"; pub const verb = "runz"; pub const argn: usize = 2; pub const send = false;
pub const usag = "cc-code-comp <runz|stat> <cmpl> <file> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .POST, .urlz = "https://godbolt.org/api/compiler/${1}/compile", .body = "@2", .ctyp = "text/plain", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://godbolt.org/api/languages", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
