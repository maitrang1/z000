pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mg-musi-gets"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "mg-musi-gets <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "GetSongBPM API key; credit getsongbpm.com";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.getsong.co/search/?api_key=${key}&type=song&lookup=${1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "search|title,tempo" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.getsong.co/search/?api_key=${key}&type=song&lookup=help", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
