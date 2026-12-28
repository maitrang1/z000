pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tf-text-flue"; pub const verb = "read"; pub const argn: usize = 2; pub const send = false;
pub const usag = "tf-text-flue <read|stat> <file> <iden> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install Node and npm install @fluent/bundle";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "node", "-e", "const{FluentBundle:B,FluentResource:R}=require(\"@fluent/bundle\");const b=new B(\"en-US\");b.addResource(new R(require(\"fs\").readFileSync(process.argv[1],\"utf8\")));console.log(b.formatPattern(b.getMessage(process.argv[2]).value))", "${1}", "${2}" };
pub const statv = [_][]const u8{ "node", "-e", "require(\"@fluent/bundle\")" };
