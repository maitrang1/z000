pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "wt-weat-time"; pub const verb = "read"; pub const argn: usize = 2; pub const send = false;
pub const usag = "wt-weat-time <read|stat> <lati> <long> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://www.7timer.info/bin/api.pl?lon=${n2}&lat=${n1}&product=civil&output=json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "dataseries|timepoint,temp2m,weather" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://www.7timer.info/bin/api.pl?lon=105.8&lat=21.0&product=civil&output=json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
