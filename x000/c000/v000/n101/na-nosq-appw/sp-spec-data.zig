pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "na-nosq-appw"; pub const verb = "list"; pub const argn: usize = 2; pub const send = false;
pub const usag = "na-nosq-appw <list|stat> <dbid> <coll> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Appwrite API key; set prjc";
pub const defs = [_][2][]const u8{ .{ "prjc", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://cloud.appwrite.io/v1/databases/${1}/collections/${2}/documents", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-Appwrite-Project", "${prjc}" }, .{ "X-Appwrite-Key", "${key}" } }, .pick = "documents" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://cloud.appwrite.io/v1/health", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-Appwrite-Project", "${prjc}" }, .{ "X-Appwrite-Key", "${key}" } }, .pick = "" };
