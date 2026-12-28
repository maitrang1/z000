pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cg-code-gatl"; pub const verb = "runz"; pub const argn: usize = 1; pub const send = true;
pub const usag = "cg-code-gatl <runz|stat> <simu> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install the Gatling bundle, gatling.sh on PATH";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "gatling.sh", "-s", "${1}" };
pub const statv = [_][]const u8{ "gatling.sh", "-h" };
