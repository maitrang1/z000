pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cb-curr-biss"; pub const verb = "rate"; pub const argn: usize = 1; pub const send = false;
pub const usag = "cb-curr-biss <rate|stat> <curr> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://stats.bis.org/api/v2/data/dataflow/BIS/WS_XRU/1.0/D.${1}?lastNObservations=3&format=csv", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://stats.bis.org/api/v2/data/dataflow/BIS/WS_XRU/1.0/D.VN.VND.A?lastNObservations=1&format=csv", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
