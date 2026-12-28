pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ic-imag-cohe"; pub const verb = "askz"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ic-imag-cohe <askz|stat> <prompt> <file> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Cohere trial key";
pub const defs = [_][2][]const u8{ .{ "modl", "c4ai-aya-vision-8b" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.cohere.com/v2/chat", .body = "{\"model\":\"${modl}\",\"messages\":[{\"role\":\"user\",\"content\":[{\"type\":\"text\",\"text\":\"${1}\"},{\"type\":\"image_url\",\"image_url\":{\"url\":\"data:image/jpeg;base64,${f2}\"}}]}]}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "message.content.0.text" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.cohere.com/v1/models?page_size=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
