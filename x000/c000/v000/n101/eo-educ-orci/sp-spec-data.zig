pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "eo-educ-orci"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "eo-educ-orci <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://pub.orcid.org/v3.0/expanded-search/?q=${1}&rows=5", .body = "", .ctyp = "application/json", .heds = &.{ .{ "accept", "application/json" } }, .pick = "expanded-result|orcid-id,given-names,family-names" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://pub.orcid.org/v3.0/expanded-search/?q=smith&rows=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "accept", "application/json" } }, .pick = "" };
