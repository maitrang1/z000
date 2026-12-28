pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "es-ecom-shif"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "es-ecom-shif <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Shift4Shop PRIVATE_KEY:TOKEN; set shop";
pub const defs = [_][2][]const u8{ .{ "shop", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://apirest.3dcart.com/3dCartWebAPI/v2/Orders?limit=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "SecureURL", "${shop}" }, .{ "PrivateKey", "${usr}" }, .{ "Token", "${pwd}" } }, .pick = "|InvoiceNumber,OrderStatusID" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://apirest.3dcart.com/3dCartWebAPI/v2/Orders?limit=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "SecureURL", "${shop}" }, .{ "PrivateKey", "${usr}" }, .{ "Token", "${pwd}" } }, .pick = "" };
