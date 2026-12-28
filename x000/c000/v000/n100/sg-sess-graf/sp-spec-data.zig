pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sg-sess-graf"; pub const verb = "send"; pub const argn: usize = 1; pub const send = true;
pub const usag = "sg-sess-graf <send|stat> <name> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Faro app key from the collector URL; set host";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "appz", "demo" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${host}/collect/${key}", .body = "{\"meta\":{\"app\":{\"name\":\"${appz}\"}},\"events\":[{\"name\":\"${1}\"}]}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/collect/${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
