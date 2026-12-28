pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sv-stok-vnst"; pub const verb = "quot"; pub const argn: usize = 1; pub const send = false;
pub const usag = "sv-stok-vnst <quot|stat> <symb> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "pip install vnstock";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "python3", "-I", "-c", "import sys\nfrom vnstock import Vnstock\nprint(Vnstock().stock(symbol=sys.argv[1],source=\"VCI\").quote.history(start=\"2026-12-01\").tail(5))", "${1}" };
pub const statv = [_][]const u8{ "python3", "-I", "-c", "import vnstock" };
