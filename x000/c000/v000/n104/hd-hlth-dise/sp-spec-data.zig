pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "hd-hlth-dise"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "hd-hlth-dise <read|stat> <ctry> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://disease.sh/v3/covid-19/countries/${1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "cases" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://disease.sh/v3/covid-19/all", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
