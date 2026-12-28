pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fm-file-mark"; pub const verb = "conv"; pub const argn: usize = 2; pub const send = false;
pub const usag = "fm-file-mark <conv|stat> <file> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "pip install markitdown";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "markitdown", "${1}", "-o", "${2}" };
pub const statv = [_][]const u8{ "markitdown", "--version" };
