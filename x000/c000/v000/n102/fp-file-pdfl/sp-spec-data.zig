pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fp-file-pdfl"; pub const verb = "join"; pub const argn: usize = 3; pub const send = false;
pub const usag = "fp-file-pdfl <join|stat> <file> <addz> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install Node and npm install pdf-lib";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "node", "-e", "const P=require(\"pdf-lib\").PDFDocument,f=require(\"fs\");(async()=>{const o=await P.create();for(const n of process.argv.slice(1,3)){const d=await P.load(f.readFileSync(n));for(const p of await o.copyPages(d,d.getPageIndices()))o.addPage(p)}f.writeFileSync(process.argv[3],await o.save(),{flag:\"wx\"})})()", "${1}", "${2}", "${3}" };
pub const statv = [_][]const u8{ "node", "-e", "require(\"pdf-lib\")" };
