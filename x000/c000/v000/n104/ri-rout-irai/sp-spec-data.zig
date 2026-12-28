pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ri-rout-irai"; pub const verb = "rout"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ri-rout-irai <rout|stat> <from> <dest> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.irail.be/connections/?from=${1}&to=${2}&format=json", .body = "", .ctyp = "application/json", .heds = &.{ .{ "user-agent", "z000-client" } }, .pick = "connection|departure.station,arrival.station,duration" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.irail.be/stations/?format=json", .body = "", .ctyp = "application/json", .heds = &.{ .{ "user-agent", "z000-client" } }, .pick = "" };
