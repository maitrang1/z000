pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pp-pate-patn"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "pp-pate-patn <read|stat> <numb> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "pip install patent-client";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "python3", "-I", "-c", "import sys\nfrom patent_client import Patent\nprint(Patent.objects.get(sys.argv[1]).title)", "${1}" };
pub const statv = [_][]const u8{ "python3", "-I", "-c", "import patent_client" };
