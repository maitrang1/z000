pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pp-paym-payo"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "pp-paym-payo <read|stat> <code> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "payOS CLIENT_ID:API_KEY";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api-merchant.payos.vn/v2/payment-requests/${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-client-id", "${usr}" }, .{ "x-api-key", "${pwd}" } }, .pick = "data.status" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api-merchant.payos.vn/v2/payment-requests/1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-client-id", "${usr}" }, .{ "x-api-key", "${pwd}" } }, .pick = "" };
