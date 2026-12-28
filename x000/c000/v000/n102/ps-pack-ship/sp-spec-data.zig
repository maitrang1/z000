pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ps-pack-ship"; pub const verb = "trac"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ps-pack-ship <trac|stat> <code> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Shiprocket API user EMAIL:PASSWORD";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://apiv2.shiprocket.in/v1/external/courier/track/awb/${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://apiv2.shiprocket.in/v1/external/settings/company/pickup", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "" };
pub const toku = "https://apiv2.shiprocket.in/v1/external/auth/login"; pub const tokb = "{\"email\":\"${usr}\",\"password\":\"${pwd}\"}"; pub const tokc = "application/json"; pub const tokp = "token"; pub const tokh = false;
