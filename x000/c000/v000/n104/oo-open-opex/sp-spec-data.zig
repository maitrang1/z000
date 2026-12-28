pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "oo-open-opex"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "oo-open-opex <find|stat> <name> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://www.openml.org/api/v1/json/data/list/data_name/${1}/limit/10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "user-agent", "z000-client" } }, .pick = "data.dataset|did,name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://www.openml.org/api/v1/json/data/list/limit/1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "user-agent", "z000-client" } }, .pick = "" };
