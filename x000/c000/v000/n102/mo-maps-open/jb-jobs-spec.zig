const reqs = @import("rq-reqs-make.zig"); pub const name = "mo-maps-open"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "localhost:8080" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/health", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/data.json" }, .{ .name = "tile", .meth = .get, .help = "sets zoom colm rowz out.", .argn = 5, .urlz = "https://{{c.host}}/data/{{1}}/{{2}}/{{3}}/{{4}}.pbf", .save = 5 } };
