pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "io-imag-orou"; pub const verb = "askz"; pub const argn: usize = 2; pub const send = false;
pub const usag = "io-imag-orou <askz|stat> <prompt> <file> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "OpenRouter key";
pub const defs = [_][2][]const u8{ .{ "modl", "google/gemma-3-27b-it:free" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://openrouter.ai/api/v1/chat/completions", .body = "{\"model\":\"${modl}\",\"messages\":[{\"role\":\"user\",\"content\":[{\"type\":\"text\",\"text\":\"${1}\"},{\"type\":\"image_url\",\"image_url\":{\"url\":\"data:image/jpeg;base64,${f2}\"}}]}]}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "choices.0.message.content" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://openrouter.ai/api/v1/key", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
