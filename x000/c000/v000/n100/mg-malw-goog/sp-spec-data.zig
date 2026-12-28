pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mg-malw-goog"; pub const verb = "chek"; pub const argn: usize = 1; pub const send = false;
pub const usag = "mg-malw-goog <chek|stat> <link> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Google Cloud API key (Safe Browsing API on)";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://safebrowsing.googleapis.com/v4/threatMatches:find?key=${key}", .body = "{\"client\":{\"clientId\":\"asms\",\"clientVersion\":\"1\"},\"threatInfo\":{\"threatTypes\":[\"MALWARE\",\"SOCIAL_ENGINEERING\",\"UNWANTED_SOFTWARE\"],\"platformTypes\":[\"ANY_PLATFORM\"],\"threatEntryTypes\":[\"URL\"],\"threatEntries\":[{\"url\":\"${1}\"}]}}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://safebrowsing.googleapis.com/v4/threatLists?key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
