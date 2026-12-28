pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ct-cdnz-twic"; pub const verb = "draw"; pub const argn: usize = 3; pub const send = false;
pub const usag = "ct-cdnz-twic <draw|stat> <path> <widt> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key; set srce";
pub const defs = [_][2][]const u8{ .{ "srce", "" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${srce}.twic.pics/${r1}?twic=v1/resize=${n2}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = ">3" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${srce}.twic.pics/", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
