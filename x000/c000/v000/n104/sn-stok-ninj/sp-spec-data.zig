pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sn-stok-ninj"; pub const verb = "quot"; pub const argn: usize = 1; pub const send = false;
pub const usag = "sn-stok-ninj <quot|stat> <symb> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "API Ninjas key; evaluation use only";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.api-ninjas.com/v1/stockprice?ticker=${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-Api-Key", "${key}" } }, .pick = "price" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.api-ninjas.com/v1/stockprice?ticker=AAPL", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-Api-Key", "${key}" } }, .pick = "" };
