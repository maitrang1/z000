pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cm-code-mave"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "cm-code-mave <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://search.maven.org/solrsearch/select?q=${1}&rows=10&wt=json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "response.docs|id,latestVersion" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://search.maven.org/solrsearch/select?q=junit&rows=1&wt=json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
