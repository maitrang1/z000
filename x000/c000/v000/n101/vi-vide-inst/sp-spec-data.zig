pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "vi-vide-inst"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "vi-vide-inst <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Instagram user access token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://graph.instagram.com/me/media?fields=id,caption,permalink&access_token=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "data|id,permalink" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://graph.instagram.com/me?fields=id&access_token=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
