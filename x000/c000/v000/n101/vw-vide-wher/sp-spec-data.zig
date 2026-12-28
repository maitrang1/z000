pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "vw-vide-wher"; pub const verb = "make"; pub const argn: usize = 1; pub const send = true;
pub const usag = "vw-vide-wher <make|stat> <endz> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Whereby API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.whereby.dev/v1/meetings", .body = "{\"endDate\":\"${1}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "roomUrl" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.whereby.dev/v1/meetings?limit=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
