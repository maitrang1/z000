pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "st-scre-thum"; pub const verb = "shot"; pub const argn: usize = 2; pub const send = false;
pub const usag = "st-scre-thum <shot|stat> <link> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://image.thum.io/get/${r1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = ">2" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://image.thum.io/get/https://example.com", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
