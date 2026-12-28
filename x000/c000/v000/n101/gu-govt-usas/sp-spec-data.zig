pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "gu-govt-usas"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "gu-govt-usas <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.usaspending.gov/api/v2/autocomplete/awarding_agency/", .body = "{\"search_text\":\"${1}\",\"limit\":10}", .ctyp = "application/json", .heds = &.{}, .pick = "results|toptier_agency.name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.usaspending.gov/api/v2/references/toptier_agencies/", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
