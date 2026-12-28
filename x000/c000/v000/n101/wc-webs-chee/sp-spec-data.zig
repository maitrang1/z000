pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "wc-webs-chee"; pub const verb = "pick"; pub const argn: usize = 2; pub const send = false;
pub const usag = "wc-webs-chee <pick|stat> <file> <slct> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install Node and npm install cheerio";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "node", "-e", "const c=require(\"cheerio\");const d=c.load(require(\"fs\").readFileSync(process.argv[1],\"utf8\"));d(process.argv[2]).each((i,e)=>console.log(d(e).text().trim()))", "${1}", "${2}" };
pub const statv = [_][]const u8{ "node", "-e", "require(\"cheerio\")" };
