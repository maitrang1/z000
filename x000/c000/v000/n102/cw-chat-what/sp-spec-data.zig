pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cw-chat-what"; pub const verb = "send"; pub const argn: usize = 2; pub const send = true;
pub const usag = "cw-chat-what <send|stat> <numb> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Meta access token; set phid to the phone number ID";
pub const defs = [_][2][]const u8{ .{ "phid", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://graph.facebook.com/v23.0/${phid}/messages", .body = "{\"messaging_product\":\"whatsapp\",\"to\":\"${1}\",\"type\":\"text\",\"text\":{\"body\":\"${2}\"}}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "messages.0.id" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://graph.facebook.com/v23.0/${phid}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
