pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cg-chat-goog"; pub const verb = "send"; pub const argn: usize = 1; pub const send = true;
pub const usag = "cg-chat-goog <send|stat> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "space webhook as KEY:TOKEN (from the webhook URL)";
pub const defs = [_][2][]const u8{ .{ "spac", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://chat.googleapis.com/v1/spaces/${spac}/messages?key=${usr}&token=${pwd}", .body = "{\"text\":\"${1}\"}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://chat.googleapis.com/$discovery/rest?version=v1", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
