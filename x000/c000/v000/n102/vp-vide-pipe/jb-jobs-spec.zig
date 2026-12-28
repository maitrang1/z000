const reqs = @import("rq-reqs-make.zig"); pub const name = "vp-vide-pipe"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "pipedapi.kavin.rocks" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/healthcheck", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://{{c.host}}/search?q={{1}}&filter=videos", .pick = "items[]" }, .{ .name = "info", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/streams/{{1}}" } };
