pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ig-invo-gnuc"; pub const verb = "read"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ig-invo-gnuc <read|stat> <name> <file> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install GnuCash";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "gnucash-cli", "--report", "run", "--name=${1}", "${2}" };
pub const statv = [_][]const u8{ "gnucash-cli", "--version" };
