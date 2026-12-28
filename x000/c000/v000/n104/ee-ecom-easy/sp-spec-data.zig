pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ee-ecom-easy"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ee-ecom-easy <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "EDD PUBLIC_KEY:TOKEN; set host";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${host}/wp-json/edd/v2/products?key=${usr}&token=${pwd}&number=10", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "products|info.title,info.status" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/wp-json/edd/v2/products?key=${usr}&token=${pwd}&number=10", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
