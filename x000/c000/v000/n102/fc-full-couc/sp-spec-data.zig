pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fc-full-couc"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "fc-full-couc <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Capella database USER:PASSWORD; set host and indx";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "indx", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${host}:18094/api/index/${indx}/query", .body = "{\"query\":{\"query\":\"${1}\"},\"size\":10}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "hits|id,score" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}:18094/api/index", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
