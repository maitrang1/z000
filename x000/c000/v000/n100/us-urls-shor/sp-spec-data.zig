pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "us-urls-shor"; pub const verb = "make"; pub const argn: usize = 1; pub const send = true;
pub const usag = "us-urls-shor <make|stat> <link> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Short.io secret key";
pub const defs = [_][2][]const u8{ .{ "domn", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.short.io/links", .body = "{\"originalURL\":\"${1}\",\"domain\":\"${domn}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "${key}" } }, .pick = "shortURL" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.short.io/api/domains", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "${key}" } }, .pick = "" };
