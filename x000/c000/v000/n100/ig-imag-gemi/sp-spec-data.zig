pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ig-imag-gemi"; pub const verb = "askz"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ig-imag-gemi <askz|stat> <prompt> <file> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Gemini API key from aistudio.google.com";
pub const defs = [_][2][]const u8{ .{ "modl", "gemini-3.5-flash-lite" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://generativelanguage.googleapis.com/v1beta/models/${modl}:generateContent", .body = "{\"contents\":[{\"parts\":[{\"text\":\"${1}\"},{\"inline_data\":{\"mime_type\":\"image/jpeg\",\"data\":\"${f2}\"}}]}]}", .ctyp = "application/json", .heds = &.{ .{ "x-goog-api-key", "${key}" } }, .pick = "candidates.0.content.parts|text" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://generativelanguage.googleapis.com/v1beta/models/${modl}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-goog-api-key", "${key}" } }, .pick = "" };
