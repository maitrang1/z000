pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "dd-data-debo"; pub const verb = "chek"; pub const argn: usize = 1; pub const send = false;
pub const usag = "dd-data-debo <chek|stat> <addr> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://disposable.debounce.io/?email=${1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "disposable" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://disposable.debounce.io/?email=a%40mailinator.com", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
