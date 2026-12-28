pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "dl-dict-lexi"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "dl-dict-lexi <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Lexicala RapidAPI key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://lexicala1.p.rapidapi.com/search?language=en&text=${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-rapidapi-key", "${key}" } }, .pick = "results|headword.text,headword.pos" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://lexicala1.p.rapidapi.com/search?language=en&text=cat", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-rapidapi-key", "${key}" } }, .pick = "" };
