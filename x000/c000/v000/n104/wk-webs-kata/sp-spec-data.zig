pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "wk-webs-kata"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "wk-webs-kata <find|stat> <link> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install katana";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "katana", "-u", "${1}", "-silent", "-d", "2" };
pub const statv = [_][]const u8{ "katana", "-version" };
