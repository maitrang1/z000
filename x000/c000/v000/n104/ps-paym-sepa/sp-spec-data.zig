pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ps-paym-sepa"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ps-paym-sepa <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "SePay API token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://my.sepay.vn/userapi/transactions/list?limit=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "transactions|transaction_date,amount_in,transaction_content" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://my.sepay.vn/userapi/transactions/list?limit=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
