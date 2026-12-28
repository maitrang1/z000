const reqs = @import("rq-reqs-make.zig"); pub const name = "cg-cryp-gktm"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.geckoterminal.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v2/networks", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/api/v2/search/pools?query={{1}}", .pick = "data[].attributes.name" }, .{ .name = "tokn", .meth = .get, .help = "network address", .argn = 2, .urlz = "https://{{c.host}}/api/v2/networks/{{1}}/tokens/{{2}}", .pick = "data.attributes.price_usd" } };
