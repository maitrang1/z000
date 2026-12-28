pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fi-file-imgb"; pub const verb = "push"; pub const argn: usize = 1; pub const send = true;
pub const usag = "fi-file-imgb <push|stat> <file> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "ImgBB API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.imgbb.com/1/upload?key=${key}", .body = "image=${f1}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .pick = "data.url" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.imgbb.com/", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
