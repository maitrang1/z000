pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "dm-data-mega"; pub const verb = "push"; pub const argn: usize = 2; pub const send = true;
pub const usag = "dm-data-mega <push|stat> <file> <path> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install MEGAcmd and run mega-login";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "mega-put", "${1}", "${2}" };
pub const statv = [_][]const u8{ "mega-version" };
