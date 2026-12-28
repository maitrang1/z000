pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "io-invo-odoo"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "io-invo-odoo <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Odoo API key; set host and dbse";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "dbse", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${host}/json/2/account.move/search_read", .body = "{\"domain\":[[\"move_type\",\"=\",\"out_invoice\"]],\"fields\":[\"name\",\"state\",\"amount_total\"],\"limit\":20}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" }, .{ "X-Odoo-Database", "${dbse}" } }, .pick = "|name,state,amount_total" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://${host}/json/2/account.move/search_read", .body = "{\"domain\":[[\"move_type\",\"=\",\"out_invoice\"]],\"fields\":[\"name\",\"state\",\"amount_total\"],\"limit\":20}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" }, .{ "X-Odoo-Database", "${dbse}" } }, .pick = "" };
