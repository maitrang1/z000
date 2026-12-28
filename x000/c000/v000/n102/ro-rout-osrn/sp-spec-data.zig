pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ro-rout-osrn"; pub const verb = "rout"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ro-rout-osrn <rout|stat> <from> <dest> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://router.project-osrm.org/route/v1/driving/${r1};${r2}?overview=false", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "routes|distance,duration" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://router.project-osrm.org/nearest/v1/driving/13.388860,52.517037", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
