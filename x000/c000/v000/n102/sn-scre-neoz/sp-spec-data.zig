pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sn-scre-neoz"; pub const verb = "shot"; pub const argn: usize = 2; pub const send = false;
pub const usag = "sn-scre-neoz <shot|stat> <link> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "ScreenshotNeo access key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.screenshotneo.com/v1/screenshot?access_key=${key}&url=${1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = ">2" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.screenshotneo.com/v1/usage?access_key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
