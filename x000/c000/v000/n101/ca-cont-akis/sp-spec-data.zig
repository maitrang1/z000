pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ca-cont-akis"; pub const verb = "chek"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ca-cont-akis <chek|stat> <text> <addr> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Akismet key; set blog to your site URL";
pub const defs = [_][2][]const u8{ .{ "blog", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://rest.akismet.com/1.1/comment-check", .body = "api_key=${key}&blog=${blog}&user_ip=${2}&comment_content=${1}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://rest.akismet.com/1.1/verify-key", .body = "api_key=${key}&blog=${blog}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .pick = "" };
