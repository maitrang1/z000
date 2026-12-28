pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "qo-qrco-opex"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "qo-qrco-opex <read|stat> <code> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://world.openbeautyfacts.org/api/v2/product/${n1}.json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "product.product_name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://world.openbeautyfacts.org/api/v2/search?page_size=1", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
