pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ss-stok-stoo"; pub const verb = "quot"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ss-stok-stoo <quot|stat> <symb> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://stooq.com/q/l/?s=${1}&f=sd2t2ohlcv&h&e=csv", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://stooq.com/q/l/?s=aapl.us&f=sd2t2ohlcv&h&e=csv", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
