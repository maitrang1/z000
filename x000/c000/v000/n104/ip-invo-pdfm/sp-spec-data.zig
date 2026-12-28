pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ip-invo-pdfm"; pub const verb = "make"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ip-invo-pdfm <make|stat> <file> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install Node and npm install pdfmake";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "node", "-e", "const P=require(\"pdfmake/build/pdfmake\"),V=require(\"pdfmake/build/vfs_fonts\"),f=require(\"fs\");P.vfs=V.pdfMake?V.pdfMake.vfs:V;P.createPdf(JSON.parse(f.readFileSync(process.argv[1],\"utf8\"))).getBuffer(b=>f.writeFileSync(process.argv[2],b,{flag:\"wx\"}))", "${1}", "${2}" };
pub const statv = [_][]const u8{ "node", "-e", "require(\"pdfmake\")" };
