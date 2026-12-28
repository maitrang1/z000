pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mk-movi-kino"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "mk-movi-kino <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Kinopoisk unofficial API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://kinopoiskapiunofficial.tech/api/v2.1/films/search-by-keyword?keyword=${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-API-KEY", "${key}" } }, .pick = "films|nameEn,nameRu,year" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://kinopoiskapiunofficial.tech/api/v2.2/films/301", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-API-KEY", "${key}" } }, .pick = "" };
