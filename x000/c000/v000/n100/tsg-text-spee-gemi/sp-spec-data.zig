pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tsg-text-spee-gemi"; pub const verb = "spea"; pub const argn: usize = 2; pub const send = false;
pub const usag = "tsg-text-spee-gemi <spea|stat> <text> <file> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Gemini API key from aistudio.google.com";
pub const defs = [_][2][]const u8{ .{ "modl", "gemini-2.5-flash-preview-tts" }, .{ "voic", "Kore" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://generativelanguage.googleapis.com/v1beta/models/${modl}:generateContent", .body = "{\"contents\":[{\"parts\":[{\"text\":\"${1}\"}]}],\"generationConfig\":{\"responseModalities\":[\"AUDIO\"],\"speechConfig\":{\"voiceConfig\":{\"prebuiltVoiceConfig\":{\"voiceName\":\"${voic}\"}}}}}", .ctyp = "application/json", .heds = &.{ .{ "x-goog-api-key", "${key}" } }, .pick = "<2candidates.0.content.parts.0.inlineData.data" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://generativelanguage.googleapis.com/v1beta/models/${modl}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-goog-api-key", "${key}" } }, .pick = "" };
