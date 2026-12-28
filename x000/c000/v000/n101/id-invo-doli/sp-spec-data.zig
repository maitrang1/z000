pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "id-invo-doli"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "id-invo-doli <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Dolibarr user API key; set host";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${host}/api/index.php/invoices?limit=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "DOLAPIKEY", "${key}" } }, .pick = "|ref,total_ttc,status" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/api/index.php/status", .body = "", .ctyp = "application/json", .heds = &.{ .{ "DOLAPIKEY", "${key}" } }, .pick = "" };
