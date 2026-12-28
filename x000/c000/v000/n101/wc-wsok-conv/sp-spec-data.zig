pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "wc-wsok-conv"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "wc-wsok-conv <read|stat> <func> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{ .{ "host", "" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${host}/api/query", .body = "{\"path\":\"${1}\",\"args\":{},\"format\":\"json\"}", .ctyp = "application/json", .heds = &.{}, .pick = "value" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/version", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
