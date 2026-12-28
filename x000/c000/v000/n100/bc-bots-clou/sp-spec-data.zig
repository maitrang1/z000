pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "bc-bots-clou"; pub const verb = "chek"; pub const argn: usize = 1; pub const send = false;
pub const usag = "bc-bots-clou <chek|stat> <token> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Turnstile secret key from dash.cloudflare.com";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://challenges.cloudflare.com/turnstile/v0/siteverify", .body = "secret=${key}&response=${1}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .pick = "success" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://challenges.cloudflare.com/turnstile/v0/siteverify", .body = "secret=${key}&response=stat", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .pick = "" };
