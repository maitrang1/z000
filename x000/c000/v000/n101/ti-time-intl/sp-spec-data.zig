pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ti-time-intl"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ti-time-intl <read|stat> <zone> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install Node";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "node", "-e", "console.log(new Date().toLocaleString(\"en-US\",{timeZone:process.argv[1]}))", "${1}" };
pub const statv = [_][]const u8{ "node", "--version" };
