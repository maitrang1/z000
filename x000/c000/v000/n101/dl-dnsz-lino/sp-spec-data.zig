pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "dl-dnsz-lino"; pub const verb = "list"; pub const argn: usize = 1; pub const send = false;
pub const usag = "dl-dnsz-lino <list|stat> <dmid> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Linode personal access token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.linode.com/v4/domains/${1}/records", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "data|type,name,target" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.linode.com/v4/domains", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
