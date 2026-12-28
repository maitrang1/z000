pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pw-push-webp"; pub const verb = "send"; pub const argn: usize = 2; pub const send = true;
pub const usag = "pw-push-webp <send|stat> <titl> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Webpushr KEY:TOKEN; set site";
pub const defs = [_][2][]const u8{ .{ "site", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.webpushr.com/v1/notification/send/all", .body = "{\"title\":\"${1}\",\"message\":\"${2}\",\"target_url\":\"${site}\"}", .ctyp = "application/json", .heds = &.{ .{ "webpushrKey", "${usr}" }, .{ "webpushrAuthToken", "${pwd}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://api.webpushr.com/v1/authentication", .body = "{}", .ctyp = "application/json", .heds = &.{ .{ "webpushrKey", "${usr}" }, .{ "webpushrAuthToken", "${pwd}" } }, .pick = "" };
