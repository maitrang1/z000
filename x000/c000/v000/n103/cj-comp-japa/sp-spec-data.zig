pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cj-comp-japa"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "cj-comp-japa <find|stat> <name> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Houjin Bangou application ID";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.houjin-bangou.nta.go.jp/4/name?id=${key}&name=${1}&type=12", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.houjin-bangou.nta.go.jp/4/num?id=${key}&number=7000012050002&type=12", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
