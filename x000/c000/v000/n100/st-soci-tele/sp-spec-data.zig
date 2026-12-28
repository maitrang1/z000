pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "st-soci-tele"; pub const verb = "post"; pub const argn: usize = 1; pub const send = true;
pub const usag = "st-soci-tele <post|stat> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "bot token from BotFather; set chat to @channel";
pub const defs = [_][2][]const u8{ .{ "chat", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.telegram.org/bot${key}/sendMessage", .body = "{\"chat_id\":\"${chat}\",\"text\":\"${1}\"}", .ctyp = "application/json", .heds = &.{}, .pick = "result.message_id" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.telegram.org/bot${key}/getMe", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
