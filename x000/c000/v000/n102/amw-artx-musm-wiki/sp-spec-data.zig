pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "amw-artx-musm-wiki"; pub const verb = "list"; pub const argn: usize = 1; pub const send = false;
pub const usag = "amw-artx-musm-wiki <list|stat> <qidz> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://query.wikidata.org/sparql?format=json&query=select%20%3Fw%20%3FwLabel%20%7B%3Fw%20wdt%3AP170%20wd%3A${1}%20.%20SERVICE%20wikibase%3Alabel%7Bbd%3AserviceParam%20wikibase%3Alanguage%20%22en%22.%7D%7D%20LIMIT%2010", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "results.bindings|wLabel.value,w.value" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://query.wikidata.org/sparql?format=json&query=ask%7B%7D", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
