pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tla-text-loca-azur"; pub const verb = "tran"; pub const argn: usize = 2; pub const send = false;
pub const usag = "tla-text-loca-azur <tran|stat> <text> <lang> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Azure Translator resource key";
pub const defs = [_][2][]const u8{ .{ "regn", "global" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.cognitive.microsofttranslator.com/translate?api-version=3.0&to=${2}", .body = "[{\"Text\":\"${1}\"}]", .ctyp = "application/json", .heds = &.{ .{ "Ocp-Apim-Subscription-Key", "${key}" }, .{ "Ocp-Apim-Subscription-Region", "${regn}" } }, .pick = "0.translations.0.text" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.cognitive.microsofttranslator.com/languages?api-version=3.0", .body = "", .ctyp = "application/json", .heds = &.{ .{ "Ocp-Apim-Subscription-Key", "${key}" }, .{ "Ocp-Apim-Subscription-Region", "${regn}" } }, .pick = "" };
