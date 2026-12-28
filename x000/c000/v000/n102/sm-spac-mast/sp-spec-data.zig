pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sm-spac-mast"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "sm-spac-mast <find|stat> <name> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://mast.stsci.edu/api/v0/invoke?request=%7B%22service%22%3A%22Mast.Name.Lookup%22%2C%22params%22%3A%7B%22input%22%3A%22${1}%22%2C%22format%22%3A%22json%22%7D%7D", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "resolvedCoordinate|canonicalName,ra,decl" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://mast.stsci.edu/api/v0/invoke?request=%7B%22service%22%3A%22Mast.Name.Lookup%22%2C%22params%22%3A%7B%22input%22%3A%22M31%22%2C%22format%22%3A%22json%22%7D%7D", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
