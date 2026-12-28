pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ss-spre-shen"; pub const verb = "list"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ss-spre-shen <list|stat> <shet> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Sheety bearer token; set user and prjc";
pub const defs = [_][2][]const u8{ .{ "user", "" }, .{ "prjc", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.sheety.co/${user}/${prjc}/${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.sheety.co/${user}/${prjc}/sheet1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
