pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pi-phot-inte"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "pi-phot-inte <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://archive.org/advancedsearch.php?q=${1}+AND+mediatype%3Aimage&fl%5B%5D=identifier&fl%5B%5D=title&rows=10&output=json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "response.docs|identifier,title" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://archive.org/advancedsearch.php?q=cat&rows=1&output=json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
