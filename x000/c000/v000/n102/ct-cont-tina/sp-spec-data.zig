pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ct-cont-tina"; pub const verb = "make"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ct-cont-tina <make|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "npm install @tinacms/cli in the project";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "npx", "--no-install", "tinacms", "build" };
pub const statv = [_][]const u8{ "npx", "--no-install", "tinacms", "--version" };
