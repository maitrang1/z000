pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tz-tunl-zrok"; pub const verb = "open"; pub const argn: usize = 1; pub const send = true;
pub const usag = "tz-tunl-zrok <open|stat> <link> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install zrok and run zrok enable";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "zrok", "share", "public", "${1}" };
pub const statv = [_][]const u8{ "zrok", "version" };
