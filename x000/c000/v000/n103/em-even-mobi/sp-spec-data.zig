pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "em-even-mobi"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "em-even-mobi <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .POST, .urlz = "https://mobilizon.fr/api", .body = "{\"query\":\"query($t:String){searchEvents(term:$t,limit:10){elements{title,url,beginsOn}}}\",\"variables\":{\"t\":\"${1}\"}}", .ctyp = "application/json", .heds = &.{}, .pick = "data.searchEvents.elements|title,beginsOn,url" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://mobilizon.fr/api", .body = "{\"query\":\"{__typename}\"}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
