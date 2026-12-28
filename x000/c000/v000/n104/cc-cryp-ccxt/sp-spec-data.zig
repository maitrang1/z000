pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cc-cryp-ccxt"; pub const verb = "quot"; pub const argn: usize = 2; pub const send = false;
pub const usag = "cc-cryp-ccxt <quot|stat> <exch> <pair> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "pip install ccxt";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "python3", "-I", "-c", "import sys,ccxt\nprint(getattr(ccxt,sys.argv[1])().fetch_ticker(sys.argv[2])[\"last\"])", "${1}", "${2}" };
pub const statv = [_][]const u8{ "python3", "-I", "-c", "import ccxt" };
