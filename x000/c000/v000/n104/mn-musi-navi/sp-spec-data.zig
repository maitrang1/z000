pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mn-musi-navi"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "mn-musi-navi <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key file; set user, salt and tokn = md5(password+salt)";
pub const defs = [_][2][]const u8{ .{ "base", "http://localhost:4533" }, .{ "user", "" }, .{ "tokn", "" }, .{ "salt", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "${base}/rest/search3?u=${user}&t=${tokn}&s=${salt}&v=1.16.1&c=z000&f=json&query=${1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "subsonic-response.searchResult3.song|title,artist" };
pub const stat: Call = .{ .meth = .GET, .urlz = "${base}/rest/ping?u=${user}&t=${tokn}&s=${salt}&v=1.16.1&c=z000&f=json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
