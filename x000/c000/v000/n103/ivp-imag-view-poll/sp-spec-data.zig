pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ivp-imag-view-poll"; pub const verb = "askz"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ivp-imag-view-poll <askz|stat> <text> <link> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Pollinations API key";
pub const defs = [_][2][]const u8{ .{ "modl", "openai" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://gen.pollinations.ai/v1/chat/completions", .body = "{\"model\":\"${modl}\",\"messages\":[{\"role\":\"user\",\"content\":[{\"type\":\"text\",\"text\":\"${1}\"},{\"type\":\"image_url\",\"image_url\":{\"url\":\"${2}\"}}]}]}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "choices.0.message.content" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://gen.pollinations.ai/account/key", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
