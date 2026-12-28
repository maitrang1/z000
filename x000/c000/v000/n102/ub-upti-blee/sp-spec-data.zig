pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ub-upti-blee"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ub-upti-blee <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Bleemeo EMAIL:PASSWORD; set acct";
pub const defs = [_][2][]const u8{ .{ "acct", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.bleemeo.com/v1/service/?monitor=true", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "JWT ${tokn}" }, .{ "X-Bleemeo-Account", "${acct}" } }, .pick = "results|label,active" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.bleemeo.com/v1/service/?monitor=true&page_size=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "JWT ${tokn}" }, .{ "X-Bleemeo-Account", "${acct}" } }, .pick = "" };
pub const toku = "https://api.bleemeo.com/v1/jwt-auth/"; pub const tokb = "{\"username\":\"${usr}\",\"password\":\"${pwd}\"}"; pub const tokc = "application/json"; pub const tokp = "token"; pub const tokh = false;
