pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "rs-rout-sear"; pub const verb = "rout"; pub const argn: usize = 4; pub const send = false;
pub const usag = "rs-rout-sear <rout|stat> <lati> <long> <latt> <lonn> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "pip install searoute";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "python3", "-I", "-c", "import sys,searoute\na=[float(v) for v in sys.argv[1:5]]\nr=searoute.searoute([a[1],a[0]],[a[3],a[2]])\nprint(r.properties[\"length\"],r.properties[\"units\"])", "${n1}", "${n2}", "${n3}", "${n4}" };
pub const statv = [_][]const u8{ "python3", "-I", "-c", "import searoute" };
