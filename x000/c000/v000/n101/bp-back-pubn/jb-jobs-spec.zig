const reqs = @import("rq-reqs-make.zig"); pub const name = "bp-back-pubn"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "ps.pndsn.com" }, .{ "pubk", "" }, .{ "subk", "" }, .{ "user", "z000" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/time/0", .say = "up" }, .{ .name = "send", .meth = .get, .help = "chan json", .argn = 2, .urlz = "https://{{c.host}}/publish/{{c.pubk}}/{{c.subk}}/0/{{1}}/0/{{2}}?uuid={{c.user}}", .live = true }, .{ .name = "hist", .meth = .get, .help = "chan", .argn = 1, .urlz = "https://{{c.host}}/v2/history/sub-key/{{c.subk}}/channel/{{1}}?count=20&uuid={{c.user}}" } };
