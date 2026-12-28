pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pe-pate-epoz"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "pe-pate-epoz <read|stat> <pubn> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "EPO OPS CONSUMER_KEY:SECRET from developers.epo.org";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://ops.epo.org/3.2/rest-services/published-data/publication/epodoc/${1}/biblio", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" }, .{ "accept", "application/json" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://ops.epo.org/3.2/rest-services/published-data/publication/epodoc/${1}/biblio", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" }, .{ "accept", "application/json" } }, .pick = "" };
pub const toku = "https://ops.epo.org/3.2/auth/accesstoken"; pub const tokb = "grant_type=client_credentials"; pub const tokc = "application/x-www-form-urlencoded"; pub const tokp = "access_token"; pub const tokh = true;
