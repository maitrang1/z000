pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "he-hlth-euro"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "he-hlth-euro <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://www.ebi.ac.uk/europepmc/webservices/rest/search?query=${1}&format=json&pageSize=5", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "resultList.result|id,title" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://www.ebi.ac.uk/europepmc/webservices/rest/search?query=zika&format=json&pageSize=1", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
