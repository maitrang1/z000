pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "is-imag-skyb"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "is-imag-skyb <find|stat> <link> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "SkyBiometry API_KEY:API_SECRET";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.skybiometry.com/fc/faces/detect.json?api_key=${usr}&api_secret=${pwd}&urls=${1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "photos.0.tags" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.skybiometry.com/fc/account/authenticate.json?api_key=${usr}&api_secret=${pwd}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
