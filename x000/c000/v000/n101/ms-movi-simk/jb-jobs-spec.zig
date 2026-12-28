const reqs = @import("rq-reqs-make.zig"); pub const name = "ms-movi-simk"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.simkl.com" }, .{ "clid", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/movies/trending?client_id={{c.clid}}", .say = "up" }, .{ .name = "srch", .meth = .get, .help = "type text", .argn = 2, .urlz = "https://{{c.host}}/search/{{1}}?q={{2}}&client_id={{c.clid}}" }, .{ .name = "tren", .meth = .get, .urlz = "https://{{c.host}}/tv/trending?client_id={{c.clid}}" } };
