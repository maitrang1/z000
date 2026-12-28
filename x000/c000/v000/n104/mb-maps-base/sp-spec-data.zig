pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mb-maps-base"; pub const verb = "pull"; pub const argn: usize = 4; pub const send = false;
pub const usag = "mb-maps-base <pull|stat> <zoom> <rowy> <colx> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://mapsneu.wien.gv.at/basemap/geolandbasemap/normal/google3857/${n1}/${n2}/${n3}.png", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = ">4" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://mapsneu.wien.gv.at/basemap/geolandbasemap/normal/google3857/8/88/139.png", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
