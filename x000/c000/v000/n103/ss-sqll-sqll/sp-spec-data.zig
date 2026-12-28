pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ss-sqll-sqll"; pub const verb = "runz"; pub const argn: usize = 1; pub const send = true;
pub const usag = "ss-sqll-sqll <runz|stat> <sqlz> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "SQLite Cloud API key; set host and dbnm";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "dbnm", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${host}/v2/weblite/sql", .body = "{\"sql\":\"${1}\",\"database\":\"${dbnm}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "data" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://${host}/v2/weblite/sql", .body = "{\"sql\":\"select 1\",\"database\":\"${dbnm}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
