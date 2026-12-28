pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "bm-bots-mtca"; pub const verb = "chek"; pub const argn: usize = 1; pub const send = false;
pub const usag = "bm-bots-mtca <chek|stat> <token> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "MTCaptcha private key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://service.mtcaptcha.com/mtcv1/api/checktoken?privatekey=${key}&token=${1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "success" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://service.mtcaptcha.com/mtcv1/api/checktoken?privatekey=${key}&token=stat", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
