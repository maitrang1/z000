pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "un-user-nhos"; pub const verb = "open"; pub const argn: usize = 2; pub const send = false;
pub const usag = "un-user-nhos <open|stat> <mail> <pass> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key; set subd and regn";
pub const defs = [_][2][]const u8{ .{ "subd", "" }, .{ "regn", "" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${subd}.auth.${regn}.nhost.run/v1/signin/email-password", .body = "{\"email\":\"${1}\",\"password\":\"${2}\"}", .ctyp = "application/json", .heds = &.{}, .pick = "session.user.id" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${subd}.auth.${regn}.nhost.run/v1/healthz", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
