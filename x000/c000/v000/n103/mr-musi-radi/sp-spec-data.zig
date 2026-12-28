pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mr-musi-radi"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "mr-musi-radi <find|stat> <name> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://de1.api.radio-browser.info/json/stations/byname/${1}?limit=10", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "|name,url" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://de1.api.radio-browser.info/json/stats", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
