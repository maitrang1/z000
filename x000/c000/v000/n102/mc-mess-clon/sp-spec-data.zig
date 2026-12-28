pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mc-mess-clon"; pub const verb = "push"; pub const argn: usize = 2; pub const send = true;
pub const usag = "mc-mess-clon <push|stat> <queu> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "CloudAMQP USER:PASSWORD; set host and vhst";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "vhst", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${host}/api/exchanges/${vhst}/amq.default/publish", .body = "{\"properties\":{},\"routing_key\":\"${1}\",\"payload\":\"${2}\",\"payload_encoding\":\"string\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/api/whoami", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
