pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cc-comp-comp"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "cc-comp-comp <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Companies House API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.company-information.service.gov.uk/search/companies?q=${1}&items_per_page=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basicu}" } }, .pick = "items|company_number,title" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.company-information.service.gov.uk/search/companies?q=bank&items_per_page=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basicu}" } }, .pick = "" };
