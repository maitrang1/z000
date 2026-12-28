pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "hw-holi-work"; pub const verb = "list"; pub const argn: usize = 2; pub const send = false;
pub const usag = "hw-holi-work <list|stat> <ctry> <year> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "pip install workalendar";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "python3", "-I", "-c", "import sys\nfrom workalendar.registry import registry\nfor d,n in registry.get(sys.argv[1])().holidays(int(sys.argv[2])): print(d,n)", "${1}", "${2}" };
pub const statv = [_][]const u8{ "python3", "-I", "-c", "import workalendar" };
