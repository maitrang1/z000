pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "is-imag-samb"; pub const verb = "askz"; pub const argn: usize = 2; pub const send = false;
pub const usag = "is-imag-samb <askz|stat> <prompt> <file> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "SambaNova API key from cloud.sambanova.ai";
pub const defs = [_][2][]const u8{ .{ "modl", "gemma-4-31B-it" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.sambanova.ai/v1/chat/completions", .body = "{\"model\":\"${modl}\",\"messages\":[{\"role\":\"user\",\"content\":[{\"type\":\"text\",\"text\":\"${1}\"},{\"type\":\"image_url\",\"image_url\":{\"url\":\"data:image/jpeg;base64,${f2}\"}}]}]}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "choices.0.message.content" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.sambanova.ai/v1/models", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
