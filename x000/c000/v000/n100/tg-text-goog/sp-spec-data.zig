pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tg-text-goog"; pub const verb = "tran"; pub const argn: usize = 2; pub const send = false;
pub const usag = "tg-text-goog <tran|stat> <text> <lang> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Google Cloud API key (Translation API on)";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://translation.googleapis.com/language/translate/v2?key=${key}", .body = "{\"q\":\"${1}\",\"target\":\"${2}\",\"format\":\"text\"}", .ctyp = "application/json", .heds = &.{}, .pick = "data.translations.0.translatedText" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://translation.googleapis.com/language/translate/v2/languages?key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
