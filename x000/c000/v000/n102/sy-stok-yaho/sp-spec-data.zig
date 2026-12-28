pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sy-stok-yaho"; pub const verb = "quot"; pub const argn: usize = 1; pub const send = false;
pub const usag = "sy-stok-yaho <quot|stat> <symb> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://query1.finance.yahoo.com/v8/finance/chart/${1}?range=1d&interval=1d", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "chart.result.0.meta.regularMarketPrice" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://query1.finance.yahoo.com/v8/finance/chart/AAPL?range=1d&interval=1d", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
