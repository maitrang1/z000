pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sa-serv-azur"; pub const verb = "call"; pub const argn: usize = 1; pub const send = true;
pub const usag = "sa-serv-azur <call|stat> <func> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Azure Function key from the portal";
pub const defs = [_][2][]const u8{ .{ "appn", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${appn}.azurewebsites.net/api/${1}?code=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${appn}.azurewebsites.net/", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
