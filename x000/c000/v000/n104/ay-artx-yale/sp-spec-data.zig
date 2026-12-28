pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ay-artx-yale"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ay-artx-yale <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://lux.collections.yale.edu/api/search/item?q=%7B%22text%22%3A%22${1}%22%7D", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "orderedItems|id" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://lux.collections.yale.edu/api/search/item?q=%7B%22text%22%3A%22map%22%7D", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
