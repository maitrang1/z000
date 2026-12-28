pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "va-vect-azur"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "va-vect-azur <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Azure AI Search key; set host and indx";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "indx", "" }, .{ "fild", "vector" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${host}/indexes/${indx}/docs/search?api-version=2024-07-01", .body = "{\"vectorQueries\":[{\"kind\":\"text\",\"text\":\"${1}\",\"fields\":\"${fild}\",\"k\":10}]}", .ctyp = "application/json", .heds = &.{ .{ "api-key", "${key}" } }, .pick = "value" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/indexes?api-version=2024-07-01&$select=name", .body = "", .ctyp = "application/json", .heds = &.{ .{ "api-key", "${key}" } }, .pick = "" };
