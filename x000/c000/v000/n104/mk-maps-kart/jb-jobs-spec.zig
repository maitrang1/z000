const reqs = @import("rq-reqs-make.zig"); pub const name = "mk-maps-kart"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "cache.kartverket.no" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/wmts/1.0.0/topo/default/webmercator/0/0/0.png", .say = "up" }, .{ .name = "tile", .meth = .get, .help = "zoom rowy colx outf", .argn = 4, .urlz = "https://{{c.host}}/v1/wmts/1.0.0/topo/default/webmercator/{{1}}/{{2}}/{{3}}.png", .save = 4 } };
