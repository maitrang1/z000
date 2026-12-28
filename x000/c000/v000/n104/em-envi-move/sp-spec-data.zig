pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "em-envi-move"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "em-envi-move <read|stat> <stid> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://www.movebank.org/movebank/service/public/json?study_id=${n1}&sensor_type=gps", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://www.movebank.org/movebank/service/public/json?study_id=2911040&sensor_type=gps&max_events_per_individual=1", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
