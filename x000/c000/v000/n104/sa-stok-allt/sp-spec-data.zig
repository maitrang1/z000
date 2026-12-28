pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sa-stok-allt"; pub const verb = "quot"; pub const argn: usize = 1; pub const send = false;
pub const usag = "sa-stok-allt <quot|stat> <symb> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Alltick token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://quote.alltick.co/quote-stock-b-api/trade-tick?token=${key}&query=%7B%22trace%22%3A%22z000%22%2C%22data%22%3A%7B%22symbol_list%22%3A%5B%7B%22code%22%3A%22${1}%22%7D%5D%7D%7D", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "data.tick_list|code,price" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://quote.alltick.co/quote-stock-b-api/trade-tick?token=${key}&query=%7B%22trace%22%3A%22z000%22%2C%22data%22%3A%7B%22symbol_list%22%3A%5B%7B%22code%22%3A%22AAPL.US%22%7D%5D%7D%7D", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
