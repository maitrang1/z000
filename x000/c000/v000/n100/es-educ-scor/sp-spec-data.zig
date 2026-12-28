pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "es-educ-scor"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "es-educ-scor <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "api.data.gov key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.data.gov/ed/collegescorecard/v1/schools?school.name=${1}&fields=id,school.name&api_key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "results" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.data.gov/ed/collegescorecard/v1/schools?per_page=1&fields=id&api_key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
