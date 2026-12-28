pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ch-code-hnse"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ch-code-hnse <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://hn.algolia.com/api/v1/search?query=${1}&tags=story&hitsPerPage=10", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "hits|title,url" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://hn.algolia.com/api/v1/search?query=zig&hitsPerPage=1", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
