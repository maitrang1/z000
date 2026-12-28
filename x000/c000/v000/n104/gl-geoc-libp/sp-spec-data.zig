pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "gl-geoc-libp"; pub const verb = "pars"; pub const argn: usize = 1; pub const send = false;
pub const usag = "gl-geoc-libp <pars|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install libpostal and pip install postal";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "python3", "-I", "-c", "import sys\nfrom postal.parser import parse_address\nfor v,k in parse_address(sys.argv[1]): print(k,v,sep=\"\\t\")", "${1}" };
pub const statv = [_][]const u8{ "python3", "-I", "-c", "import postal" };
