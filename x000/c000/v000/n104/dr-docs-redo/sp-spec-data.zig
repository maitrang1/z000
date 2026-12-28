pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "dr-docs-redo"; pub const verb = "make"; pub const argn: usize = 2; pub const send = false;
pub const usag = "dr-docs-redo <make|stat> <file> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "npm install @redocly/cli";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "npx", "--no-install", "@redocly/cli", "build-docs", "${1}", "-o", "${2}" };
pub const statv = [_][]const u8{ "npx", "--no-install", "@redocly/cli", "--version" };
