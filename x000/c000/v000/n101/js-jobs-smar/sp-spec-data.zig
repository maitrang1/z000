pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "js-jobs-smar"; pub const verb = "list"; pub const argn: usize = 1; pub const send = false;
pub const usag = "js-jobs-smar <list|stat> <comp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.smartrecruiters.com/v1/companies/${1}/postings?limit=10", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "content|name,location.city" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.smartrecruiters.com/v1/companies/smartrecruiters/postings?limit=1", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
