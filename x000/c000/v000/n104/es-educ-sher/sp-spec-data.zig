pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "es-educ-sher"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "es-educ-sher <find|stat> <issn> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Sherpa API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://v2.sherpa.ac.uk/cgi/retrieve?item-type=publication&format=Json&api-key=${key}&filter=%5B%5B%22issn%22%2C%22equals%22%2C%22${1}%22%5D%5D", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "items|title.0.title,id" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://v2.sherpa.ac.uk/cgi/retrieve?item-type=publication&format=Json&limit=1&api-key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
