pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "od-open-dbpe"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "od-open-dbpe <read|stat> <page> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://dbpedia.org/sparql?format=json&query=select%20%3Fa%20%7B%3Chttp%3A%2F%2Fdbpedia.org%2Fresource%2F${r1}%3E%20dbo%3Aabstract%20%3Fa%20filter%28lang%28%3Fa%29%3D%27en%27%29%7D", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "results.bindings|a.value" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://dbpedia.org/sparql?format=json&query=ask%7B%3Fs%20%3Fp%20%3Fo%7D", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
