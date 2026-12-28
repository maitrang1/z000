pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "aa-apis-azur"; pub const verb = "call"; pub const argn: usize = 1; pub const send = false;
pub const usag = "aa-apis-azur <call|stat> <path> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "API Management subscription key; set host";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${host}/${r1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "Ocp-Apim-Subscription-Key", "${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/status-0123456789abcdef", .body = "", .ctyp = "application/json", .heds = &.{ .{ "Ocp-Apim-Subscription-Key", "${key}" } }, .pick = "" };
