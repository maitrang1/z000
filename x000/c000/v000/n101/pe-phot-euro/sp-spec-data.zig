pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pe-phot-euro"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "pe-phot-euro <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Europeana API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.europeana.eu/record/v2/search.json?wskey=${key}&query=${1}&media=true&rows=5", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "items|title.0,edmPreview.0" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.europeana.eu/record/v2/search.json?wskey=${key}&query=paris&rows=1", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
