pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ep-ecom-pres"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ep-ecom-pres <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "PrestaShop webservice key; set host to your shop";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${host}/api/products?output_format=JSON&display=full&limit=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basicu}" } }, .pick = "products|id,price" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/api?output_format=JSON", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basicu}" } }, .pick = "" };
