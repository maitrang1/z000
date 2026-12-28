pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "dm-data-mail"; pub const verb = "chek"; pub const argn: usize = 1; pub const send = false;
pub const usag = "dm-data-mail <chek|stat> <mail> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "MailboxValidator API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.mailboxvalidator.com/v2/validation/single?email=${1}&key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.mailboxvalidator.com/v2/validation/single?email=a%40example.com&key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
