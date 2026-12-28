pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cw-code-webp"; pub const verb = "runz"; pub const argn: usize = 1; pub const send = true;
pub const usag = "cw-code-webp <runz|stat> <link> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "WebPageTest API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://www.webpagetest.org/runtest.php?url=${1}&k=${key}&f=json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "data.userUrl" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://www.webpagetest.org/testBalance.php?k=${key}&f=json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
