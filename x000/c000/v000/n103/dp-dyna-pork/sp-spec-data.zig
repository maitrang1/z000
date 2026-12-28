pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "dp-dyna-pork"; pub const verb = "sets"; pub const argn: usize = 3; pub const send = true;
pub const usag = "dp-dyna-pork <sets|stat> <name> <subz> <addr> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Porkbun API_KEY:SECRET_KEY";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.porkbun.com/api/json/v3/dns/editByNameType/${1}/A/${2}", .body = "{\"apikey\":\"${usr}\",\"secretapikey\":\"${pwd}\",\"content\":\"${3}\"}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://api.porkbun.com/api/json/v3/ping", .body = "{\"apikey\":\"${usr}\",\"secretapikey\":\"${pwd}\"}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
