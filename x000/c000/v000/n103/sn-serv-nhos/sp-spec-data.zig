pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sn-serv-nhos"; pub const verb = "runz"; pub const argn: usize = 1; pub const send = false;
pub const usag = "sn-serv-nhos <runz|stat> <path> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key; set subd and regn";
pub const defs = [_][2][]const u8{ .{ "subd", "" }, .{ "regn", "" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${subd}.functions.${regn}.nhost.run/v1/${r1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${subd}.functions.${regn}.nhost.run/v1/", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
