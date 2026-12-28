pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cz-cert-zero"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "cz-cert-zero <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "ZeroSSL access key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.zerossl.com/certificates?access_key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "results|common_name,status,expires" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.zerossl.com/certificates?access_key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
