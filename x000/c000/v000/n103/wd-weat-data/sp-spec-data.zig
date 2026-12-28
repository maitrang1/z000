pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "wd-weat-data"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "wd-weat-data <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api-open.data.gov.sg/v2/real-time/api/two-hr-forecast", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "data.items.0.forecasts|area,forecast" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api-open.data.gov.sg/v2/real-time/api/two-hr-forecast", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
