pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "qt-quot-thei"; pub const verb = "quot"; pub const argn: usize = 0; pub const send = false;
pub const usag = "qt-quot-thei <quot|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://quotes.rest/qod?language=en", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "contents.quotes.0.quote" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://quotes.rest/qod/categories", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
