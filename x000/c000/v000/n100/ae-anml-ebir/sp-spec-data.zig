pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ae-anml-ebir"; pub const verb = "list"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ae-anml-ebir <list|stat> <regn> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "eBird API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.ebird.org/v2/data/obs/${1}/recent?maxResults=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-ebirdapitoken", "${key}" } }, .pick = "|comName,locName,obsDt" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.ebird.org/v2/data/obs/US/recent?maxResults=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-ebirdapitoken", "${key}" } }, .pick = "" };
