pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "dl-dict-lang"; pub const verb = "chek"; pub const argn: usize = 1; pub const send = false;
pub const usag = "dl-dict-lang <chek|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.languagetool.org/v2/check", .body = "text=${1}&language=en-US", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .pick = "matches|message" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.languagetool.org/v2/languages", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
