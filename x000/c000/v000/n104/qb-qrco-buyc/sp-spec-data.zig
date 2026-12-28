pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "qb-qrco-buyc"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "qb-qrco-buyc <read|stat> <code> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Buycott access token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://www.buycott.com/api/v4/products/lookup?barcode=${n1}&access_token=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "products|product_name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://www.buycott.com/api/v4/products/lookup?barcode=0049000028911&access_token=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
