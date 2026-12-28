pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "uf-user-fron"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "uf-user-fron <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Frontegg CLIENT_ID:API_KEY";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.frontegg.com/identity/resources/users/v3", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "items|id,email" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.frontegg.com/identity/resources/users/v3?_limit=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "" };
pub const toku = "https://api.frontegg.com/auth/vendor"; pub const tokb = "{\"clientId\":\"${usr}\",\"secret\":\"${pwd}\"}"; pub const tokc = "application/json"; pub const tokp = "token"; pub const tokh = false;
