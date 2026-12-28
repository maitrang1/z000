pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "eo-even-opda"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "eo-even-opda <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://public.opendatasoft.com/api/explore/v2.1/catalog/datasets/evenements-publics-openagenda/records?where=%22${1}%22&limit=10", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "results|title_fr,firstdate_begin,location_city" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://public.opendatasoft.com/api/explore/v2.1/catalog/datasets/evenements-publics-openagenda/records?limit=1", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
