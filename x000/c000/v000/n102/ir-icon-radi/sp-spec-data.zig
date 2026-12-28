pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ir-icon-radi"; pub const verb = "pull"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ir-icon-radi <pull|stat> <icon> <file> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://raw.githubusercontent.com/radix-ui/icons/master/packages/radix-icons/icons/${r1}.svg", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = ">2" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://raw.githubusercontent.com/radix-ui/icons/master/README.md", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
