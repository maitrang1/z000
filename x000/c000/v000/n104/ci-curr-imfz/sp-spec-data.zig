pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ci-curr-imfz"; pub const verb = "rate"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ci-curr-imfz <rate|stat> <curr> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.imf.org/external/sdmx/2.1/data/IMF.STA,ER/${1}.USD_XDC.PA_RT.M?lastNObservations=3", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.imf.org/external/sdmx/2.1/dataflow/IMF.STA/ER", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
