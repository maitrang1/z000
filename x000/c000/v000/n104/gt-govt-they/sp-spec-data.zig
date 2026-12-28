pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "gt-govt-they"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "gt-govt-they <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "TheyWorkForYou API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://www.theyworkforyou.com/api/getMPs?key=${key}&search=${1}&output=json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "|name,party" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://www.theyworkforyou.com/api/getParliaments?key=${key}&output=json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
