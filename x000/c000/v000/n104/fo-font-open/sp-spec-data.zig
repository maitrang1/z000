pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fo-font-open"; pub const verb = "pull"; pub const argn: usize = 1; pub const send = false;
pub const usag = "fo-font-open <pull|stat> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://github.com/antijingoist/opendyslexic/archive/refs/heads/master.zip", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = ">1" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.github.com/repos/antijingoist/opendyslexic", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
