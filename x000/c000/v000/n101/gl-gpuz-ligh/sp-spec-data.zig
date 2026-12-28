pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "gl-gpuz-ligh"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "gl-gpuz-ligh <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "pip install lightning-sdk and run lightning login";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "lightning", "list", "studios" };
pub const statv = [_][]const u8{ "lightning", "--version" };
