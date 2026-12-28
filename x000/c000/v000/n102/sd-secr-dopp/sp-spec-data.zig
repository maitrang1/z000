pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sd-secr-dopp"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "sd-secr-dopp <read|stat> <name> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Doppler service token; set prjc";
pub const defs = [_][2][]const u8{ .{ "prjc", "" }, .{ "cnfg", "dev" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.doppler.com/v3/configs/config/secret?project=${prjc}&config=${cnfg}&name=${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "value.computed" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.doppler.com/v3/me", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
