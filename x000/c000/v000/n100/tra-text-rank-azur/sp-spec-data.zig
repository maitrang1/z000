pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tra-text-rank-azur"; pub const verb = "rank"; pub const argn: usize = 1; pub const send = false;
pub const usag = "tra-text-rank-azur <rank|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Azure AI Search key; set host and indx";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "indx", "" }, .{ "semc", "default" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${host}/indexes/${indx}/docs/search?api-version=2024-07-01", .body = "{\"search\":\"${1}\",\"queryType\":\"semantic\",\"semanticConfiguration\":\"${semc}\",\"top\":10}", .ctyp = "application/json", .heds = &.{ .{ "api-key", "${key}" } }, .pick = "value" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/indexes?api-version=2024-07-01&$select=name", .body = "", .ctyp = "application/json", .heds = &.{ .{ "api-key", "${key}" } }, .pick = "" };
