pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tll-text-loca-ling"; pub const verb = "pull"; pub const argn: usize = 0; pub const send = false;
pub const usag = "tll-text-loca-ling <pull|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "npm install @lingui/cli in the project";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "npx", "--no-install", "lingui", "extract" };
pub const statv = [_][]const u8{ "npx", "--no-install", "lingui", "--version" };
