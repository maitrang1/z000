pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mn-medi-netl"; pub const verb = "draw"; pub const argn: usize = 3; pub const send = false;
pub const usag = "mn-medi-netl <draw|stat> <path> <widt> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key; set site";
pub const defs = [_][2][]const u8{ .{ "site", "" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${site}/.netlify/images?url=/${r1}&w=${n2}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = ">3" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${site}/", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
