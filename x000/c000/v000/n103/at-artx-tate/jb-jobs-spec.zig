const reqs = @import("rq-reqs-make.zig"); pub const name = "at-artx-tate"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "raw.githubusercontent.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/tategallery/collection/master/README.md", .say = "up" }, .{ .name = "arts", .meth = .get, .help = "out-csv", .argn = 1, .urlz = "https://{{c.host}}/tategallery/collection/master/artist_data.csv", .save = 1 }, .{ .name = "work", .meth = .get, .help = "out-csv", .argn = 1, .urlz = "https://{{c.host}}/tategallery/collection/master/artwork_data.csv", .save = 1 } };
