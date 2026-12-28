pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fb-file-boxz"; pub const verb = "list"; pub const argn: usize = 1; pub const send = false;
pub const usag = "fb-file-boxz <list|stat> <fold> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Box developer token (expires hourly)";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.box.com/2.0/folders/${1}/items", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "entries|type,id,name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.box.com/2.0/users/me", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
