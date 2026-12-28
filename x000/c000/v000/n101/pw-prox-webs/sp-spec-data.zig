pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pw-prox-webs"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "pw-prox-webs <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Webshare API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://proxy.webshare.io/api/v2/proxy/list/?mode=direct&page_size=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Token ${key}" } }, .pick = "results|proxy_address,port,country_code" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://proxy.webshare.io/api/v2/proxy/list/?mode=direct&page_size=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Token ${key}" } }, .pick = "" };
