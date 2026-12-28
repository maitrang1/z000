pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tp-time-pyth"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "tp-time-pyth <read|stat> <zone> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install Python 3.9+ (tzdata on Windows)";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "python3", "-I", "-c", "import sys,datetime,zoneinfo\nprint(datetime.datetime.now(zoneinfo.ZoneInfo(sys.argv[1])).isoformat())", "${1}" };
pub const statv = [_][]const u8{ "python3", "-I", "-c", "import zoneinfo" };
