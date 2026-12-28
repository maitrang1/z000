pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "bo-book-open"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "bo-book-open <find|stat> <isbn> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.openbd.jp/v1/get?isbn=${n1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "|summary.title,summary.author" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.openbd.jp/v1/get?isbn=9784780802047", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
