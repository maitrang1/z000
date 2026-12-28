pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ee-even-even"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ee-even-even <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Eventbrite private token";
pub const defs = [_][2][]const u8{ .{ "orgz", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://www.eventbriteapi.com/v3/organizations/${orgz}/events/", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "events|id,name.text,start.local" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://www.eventbriteapi.com/v3/users/me/", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
