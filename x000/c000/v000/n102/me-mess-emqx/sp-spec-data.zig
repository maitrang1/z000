pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "me-mess-emqx"; pub const verb = "send"; pub const argn: usize = 2; pub const send = true;
pub const usag = "me-mess-emqx <send|stat> <tpcz> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "EMQX APP_ID:APP_SECRET; set host";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${host}:8443/api/v5/publish", .body = "{\"topic\":\"${1}\",\"payload\":\"${2}\",\"qos\":1}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}:8443/api/v5/clients?limit=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
