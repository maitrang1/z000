pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mb-mail-butt"; pub const verb = "make"; pub const argn: usize = 2; pub const send = true;
pub const usag = "mb-mail-butt <make|stat> <subj> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Buttondown API key; makes a draft";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.buttondown.com/v1/emails", .body = "{\"subject\":\"${1}\",\"body\":\"${2}\",\"status\":\"draft\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Token ${key}" } }, .pick = "id" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.buttondown.com/v1/subscribers", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Token ${key}" } }, .pick = "" };
