const reqs = @import("rq-reqs-make.zig"); pub const name = "ee-envi-epaz"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://data.epa.gov/efservice/tri_facility/rows/0:1/JSON", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "tabl colm valu", .argn = 3, .urlz = "https://data.epa.gov/efservice/{{1}}/{{2}}/{{3}}/rows/0:50/JSON" } };
