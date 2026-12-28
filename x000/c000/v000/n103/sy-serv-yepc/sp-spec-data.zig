pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sy-serv-yepc"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "sy-serv-yepc <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "YepCode API token; set team";
pub const defs = [_][2][]const u8{ .{ "team", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://cloud.yepcode.io/api/${team}/rest/processes", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-api-token", "${key}" } }, .pick = "data|id,name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://cloud.yepcode.io/api/${team}/rest/processes", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-api-token", "${key}" } }, .pick = "" };
