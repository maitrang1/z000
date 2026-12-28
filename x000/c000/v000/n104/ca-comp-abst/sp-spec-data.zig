pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ca-comp-abst"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ca-comp-abst <find|stat> <doma> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Abstract company API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://companyenrichment.abstractapi.com/v2/?api_key=${key}&domain=${1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "company_name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://companyenrichment.abstractapi.com/v2/?api_key=${key}&domain=google.com", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
