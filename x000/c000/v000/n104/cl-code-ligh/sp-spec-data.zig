pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cl-code-ligh"; pub const verb = "runz"; pub const argn: usize = 1; pub const send = false;
pub const usag = "cl-code-ligh <runz|stat> <link> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Google PageSpeed API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://www.googleapis.com/pagespeedonline/v5/runPagespeed?url=${1}&key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "lighthouseResult.categories.performance.score" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://www.googleapis.com/pagespeedonline/v5/runPagespeed?url=https%3A%2F%2Fexample.com&key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
