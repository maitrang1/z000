const reqs = @import("rq-reqs-make.zig"); pub const name = "mi-musi-itun"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "itunes.apple.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/search?term=beatles&limit=1", .say = "up" }, .{ .name = "song", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/search?term={{1}}&entity=song&limit=10", .pick = "results[].trackName" }, .{ .name = "albm", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/search?term={{1}}&entity=album&limit=10", .pick = "results[].collectionName" } };
