pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ef-even-fast"; pub const verb = "send"; pub const argn: usize = 2; pub const send = true;
pub const usag = "ef-even-fast <send|stat> <chan> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Fastly API token; set srvc";
pub const defs = [_][2][]const u8{ .{ "srvc", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.fastly.com/service/${srvc}/publish/", .body = "{\"items\":[{\"channel\":\"${1}\",\"formats\":{\"http-stream\":{\"content\":\"${2}\\n\"}}}]}", .ctyp = "application/json", .heds = &.{ .{ "Fastly-Key", "${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.fastly.com/service/${srvc}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "Fastly-Key", "${key}" } }, .pick = "" };
