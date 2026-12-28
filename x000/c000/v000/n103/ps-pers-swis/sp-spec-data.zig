pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ps-pers-swis"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ps-pers-swis <read|stat> <juln> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "pip install pyswisseph; arg is a Julian day";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "python3", "-I", "-c", "import sys,swisseph as s\nfor i in range(10): print(s.get_planet_name(i), round(s.calc_ut(float(sys.argv[1]),i)[0][0],4))", "${n1}" };
pub const statv = [_][]const u8{ "python3", "-I", "-c", "import swisseph" };
