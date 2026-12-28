pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ba-back-appw"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ba-back-appw <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Appwrite API key; set prjc";
pub const defs = [_][2][]const u8{ .{ "prjc", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://cloud.appwrite.io/v1/databases", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-Appwrite-Project", "${prjc}" }, .{ "X-Appwrite-Key", "${key}" } }, .pick = "databases|$id,name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://cloud.appwrite.io/v1/health", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-Appwrite-Project", "${prjc}" }, .{ "X-Appwrite-Key", "${key}" } }, .pick = "" };
