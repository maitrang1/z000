pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "di-data-intx"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "di-data-intx <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "npm install -g @internxt/cli and internxt login";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "internxt", "list" };
pub const statv = [_][]const u8{ "internxt", "--version" };
