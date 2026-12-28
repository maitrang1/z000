pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fo-food-open"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "fo-food-open <read|stat> <code> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://world.openfoodfacts.org/api/v2/product/${1}.json?fields=product_name,brands,nutriscore_grade", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "product" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://world.openfoodfacts.org/api/v2/product/3017624010701.json?fields=product_name", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
