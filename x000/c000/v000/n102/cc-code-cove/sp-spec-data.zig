pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cc-code-cove"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "cc-code-cove <read|stat> <repo> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://coveralls.io/github/${r1}.json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "covered_percent" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://coveralls.io/github/lemurheavy/coveralls-ruby.json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
