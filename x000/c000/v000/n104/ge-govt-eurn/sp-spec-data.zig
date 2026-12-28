pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ge-govt-eurn"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ge-govt-eurn <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://data.europarl.europa.eu/api/v2/meps/show-current?format=application%2Fld%2Bjson&limit=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "accept", "application/ld+json" }, .{ "user-agent", "z000-client" } }, .pick = "data|identifier,label" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://data.europarl.europa.eu/api/v2/meps/show-current?format=application%2Fld%2Bjson&limit=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "accept", "application/ld+json" }, .{ "user-agent", "z000-client" } }, .pick = "" };
