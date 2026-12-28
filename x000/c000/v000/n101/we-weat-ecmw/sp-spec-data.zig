pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "we-weat-ecmw"; pub const verb = "pull"; pub const argn: usize = 2; pub const send = false;
pub const usag = "we-weat-ecmw <pull|stat> <date> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://data.ecmwf.int/forecasts/${n1}/00z/ifs/0p25/oper/${n1}000000-0h-oper-fc.index", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = ">2" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://data.ecmwf.int/forecasts/", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
