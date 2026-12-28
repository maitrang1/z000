pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sa-sqll-airt"; pub const verb = "list"; pub const argn: usize = 1; pub const send = false;
pub const usag = "sa-sqll-airt <list|stat> <tabl> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Airtable personal access token; set base";
pub const defs = [_][2][]const u8{ .{ "base", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.airtable.com/v0/${base}/${1}?maxRecords=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "records|id,fields" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.airtable.com/v0/meta/whoami", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
