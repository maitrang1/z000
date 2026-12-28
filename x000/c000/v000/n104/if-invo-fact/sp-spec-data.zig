pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "if-invo-fact"; pub const verb = "pack"; pub const argn: usize = 3; pub const send = false;
pub const usag = "if-invo-fact <pack|stat> <file> <xmlz> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "pip install factur-x";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "python3", "-I", "-c", "import sys\nfrom facturx import generate_from_file\ngenerate_from_file(sys.argv[1],open(sys.argv[2],\"rb\").read(),output_pdf_file=sys.argv[3])", "${1}", "${2}", "${3}" };
pub const statv = [_][]const u8{ "python3", "-I", "-c", "import facturx" };
