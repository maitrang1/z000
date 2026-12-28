pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pg-pack-ghnz"; pub const verb = "trac"; pub const argn: usize = 1; pub const send = false;
pub const usag = "pg-pack-ghnz <trac|stat> <code> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "GHN API token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://online-gateway.ghn.vn/shiip/public-api/v2/shipping-order/detail", .body = "{\"order_code\":\"${1}\"}", .ctyp = "application/json", .heds = &.{ .{ "Token", "${key}" } }, .pick = "data.status" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://online-gateway.ghn.vn/shiip/public-api/master-data/province", .body = "", .ctyp = "application/json", .heds = &.{ .{ "Token", "${key}" } }, .pick = "" };
