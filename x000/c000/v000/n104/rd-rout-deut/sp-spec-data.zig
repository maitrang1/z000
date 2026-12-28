pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "rd-rout-deut"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "rd-rout-deut <find|stat> <name> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "DB CLIENT_ID:API_KEY";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://apis.deutschebahn.com/db-api-marketplace/apis/timetables/v1/station/${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "DB-Client-Id", "${usr}" }, .{ "DB-Api-Key", "${pwd}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://apis.deutschebahn.com/db-api-marketplace/apis/timetables/v1/station/BLS", .body = "", .ctyp = "application/json", .heds = &.{ .{ "DB-Client-Id", "${usr}" }, .{ "DB-Api-Key", "${pwd}" } }, .pick = "" };
