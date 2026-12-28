pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "si-stok-igap"; pub const verb = "open"; pub const argn: usize = 0; pub const send = false;
pub const usag = "si-stok-igap <open|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "IG demo USERNAME:PASSWORD; set apik";
pub const defs = [_][2][]const u8{ .{ "apik", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://demo-api.ig.com/gateway/deal/session", .body = "{\"identifier\":\"${usr}\",\"password\":\"${pwd}\"}", .ctyp = "application/json", .heds = &.{ .{ "X-IG-API-KEY", "${apik}" }, .{ "Version", "3" } }, .pick = "accountId" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://demo-api.ig.com/gateway/deal/session", .body = "{\"identifier\":\"${usr}\",\"password\":\"${pwd}\"}", .ctyp = "application/json", .heds = &.{ .{ "X-IG-API-KEY", "${apik}" }, .{ "Version", "3" } }, .pick = "" };
