pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ea-even-aive"; pub const verb = "send"; pub const argn: usize = 2; pub const send = true;
pub const usag = "ea-even-aive <send|stat> <tpcz> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Aiven USER:PASSWORD; set host to the REST proxy host:port";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${host}/topics/${1}", .body = "{\"records\":[{\"value\":{\"text\":\"${2}\"}}]}", .ctyp = "application/vnd.kafka.json.v2+json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/topics", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
