pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ss-spac-simb"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ss-spac-simb <find|stat> <name> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://simbad.cds.unistra.fr/simbad/sim-tap/sync?request=doQuery&lang=adql&format=json&query=SELECT%20main_id,ra,dec%20FROM%20basic%20JOIN%20ident%20ON%20oidref=oid%20WHERE%20id=%27${1}%27", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "data" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://simbad.cds.unistra.fr/simbad/sim-tap/availability", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
