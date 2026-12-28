pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "be-back-enco"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "be-back-enco <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install the Encore CLI, run in an app folder";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "encore", "secret", "list" };
pub const statv = [_][]const u8{ "encore", "version" };
