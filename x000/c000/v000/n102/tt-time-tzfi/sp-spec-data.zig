pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tt-time-tzfi"; pub const verb = "find"; pub const argn: usize = 2; pub const send = false;
pub const usag = "tt-time-tzfi <find|stat> <lati> <long> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "pip install timezonefinder";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "python3", "-I", "-c", "import sys\nfrom timezonefinder import TimezoneFinder\nprint(TimezoneFinder().timezone_at(lat=float(sys.argv[1]),lng=float(sys.argv[2])))", "${n1}", "${n2}" };
pub const statv = [_][]const u8{ "python3", "-I", "-c", "import timezonefinder" };
