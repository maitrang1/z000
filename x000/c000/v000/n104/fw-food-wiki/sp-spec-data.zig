pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fw-food-wiki"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "fw-food-wiki <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://www.wikidata.org/w/api.php?action=query&list=search&srsearch=haswbstatement%3AP31%3DQ2095+${1}&format=json", .body = "", .ctyp = "application/json", .heds = &.{ .{ "user-agent", "z000-client" } }, .pick = "query.search|title" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://www.wikidata.org/w/api.php?action=query&list=search&srsearch=haswbstatement%3AP31%3DQ2095&format=json&srlimit=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "user-agent", "z000-client" } }, .pick = "" };
