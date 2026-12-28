pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "vm-vehi-motz"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "vm-vehi-motz <read|stat> <plat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "MOT CLIENT_ID:SECRET:API_KEY; set tnnt to the tenant id";
pub const defs = [_][2][]const u8{ .{ "tnnt", "" }, .{ "keys", "ke-keys.txt" } };
