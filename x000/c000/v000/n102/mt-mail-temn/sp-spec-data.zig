pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mt-mail-temn"; pub const verb = "make"; pub const argn: usize = 0; pub const send = false;
pub const usag = "mt-mail-temn <make|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.tempmail.lol/v2/inbox/create", .body = "{}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://tempmail.lol/", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
