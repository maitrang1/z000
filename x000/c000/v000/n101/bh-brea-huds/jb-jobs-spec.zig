const reqs = @import("rq-reqs-make.zig"); pub const name = "bh-brea-huds"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "cavalier.hudsonrock.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/json/v2/osint-tools/search-by-domain?domain=example.com", .say = "up" }, .{ .name = "mail", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://{{c.host}}/api/json/v2/osint-tools/search-by-email?email={{1}}" }, .{ .name = "doma", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/api/json/v2/osint-tools/search-by-domain?domain={{1}}" } };
