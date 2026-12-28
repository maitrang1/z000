const reqs = @import("rq-reqs-make.zig"); pub const name = "av-artx-vaaz"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.vam.ac.uk/v2/objects/search?page_size=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://api.vam.ac.uk/v2/objects/search?q={{1}}&page_size=20", .pick = "records[]" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://api.vam.ac.uk/v2/museumobject/{{1}}" } };
