pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sa-serv-appw"; pub const verb = "call"; pub const argn: usize = 2; pub const send = true;
pub const usag = "sa-serv-appw <call|stat> <func> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Appwrite API key; set prjc";
pub const defs = [_][2][]const u8{ .{ "prjc", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://cloud.appwrite.io/v1/functions/${1}/executions", .body = "{\"body\":\"${2}\",\"async\":false}", .ctyp = "application/json", .heds = &.{ .{ "X-Appwrite-Project", "${prjc}" }, .{ "X-Appwrite-Key", "${key}" } }, .pick = "responseBody" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://cloud.appwrite.io/v1/health", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-Appwrite-Project", "${prjc}" }, .{ "X-Appwrite-Key", "${key}" } }, .pick = "" };
