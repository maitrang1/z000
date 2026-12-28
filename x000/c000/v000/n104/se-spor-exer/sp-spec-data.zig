pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "se-spor-exer"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "se-spor-exer <find|stat> <name> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "ExerciseDB RapidAPI key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://exercisedb.p.rapidapi.com/exercises/name/${1}?limit=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-rapidapi-key", "${key}" } }, .pick = "|name,target,equipment" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://exercisedb.p.rapidapi.com/status", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-rapidapi-key", "${key}" } }, .pick = "" };
