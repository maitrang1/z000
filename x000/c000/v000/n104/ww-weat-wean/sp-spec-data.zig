pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ww-weat-wean"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ww-weat-wean <read|stat> <city> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Weatherstack access key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.weatherstack.com/current?access_key=${key}&query=${1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "current.temperature" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.weatherstack.com/current?access_key=${key}&query=Hanoi", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
