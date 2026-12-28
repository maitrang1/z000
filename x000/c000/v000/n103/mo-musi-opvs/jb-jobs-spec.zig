const reqs = @import("rq-reqs-make.zig"); pub const name = "mo-musi-opvs"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.openverse.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/audio/?q=rain&page_size=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/v1/audio/?q={{1}}&page_size=20", .pick = "results[].url" } };
