pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "uc-urls-clea"; pub const verb = "make"; pub const argn: usize = 1; pub const send = true;
pub const usag = "uc-urls-clea <make|stat> <link> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .POST, .urlz = "https://cleanuri.com/api/v1/shorten", .body = "url=${1}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .pick = "result_url" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://cleanuri.com/", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
