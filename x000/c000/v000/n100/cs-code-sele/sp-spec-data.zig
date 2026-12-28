pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cs-code-sele"; pub const verb = "runz"; pub const argn: usize = 1; pub const send = false;
pub const usag = "cs-code-sele <runz|stat> <file> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "npm install -g selenium-side-runner";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "selenium-side-runner", "${1}" };
pub const statv = [_][]const u8{ "selenium-side-runner", "--version" };
