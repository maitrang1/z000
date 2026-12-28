pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tg-text-gemi"; pub const verb = "embd"; pub const argn: usize = 1; pub const send = false;
pub const usag = "tg-text-gemi <embd|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Gemini API key from aistudio.google.com";
pub const defs = [_][2][]const u8{ .{ "modl", "gemini-embedding-001" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://generativelanguage.googleapis.com/v1beta/models/${modl}:embedContent", .body = "{\"content\":{\"parts\":[{\"text\":\"${1}\"}]}}", .ctyp = "application/json", .heds = &.{ .{ "x-goog-api-key", "${key}" } }, .pick = "embedding.values" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://generativelanguage.googleapis.com/v1beta/models/${modl}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-goog-api-key", "${key}" } }, .pick = "" };
