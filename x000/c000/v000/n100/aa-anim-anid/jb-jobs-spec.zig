const reqs = @import("rq-reqs-make.zig"); pub const name = "aa-anim-anid"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.anidb.net:9001" }, .{ "clie", "" }, .{ "vers", "1" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "hotz", .meth = .emit, .body = "http://api.anidb.net:9001/httpapi?request=hotanime&client={{c.clie}}&clientver={{c.vers}}&protover=1\n", .kind = .form }, .{ .name = "getz", .meth = .emit, .help = "anime-id", .argn = 1, .body = "http://api.anidb.net:9001/httpapi?request=anime&aid={{1}}&client={{c.clie}}&clientver={{c.vers}}&protover=1\n", .kind = .form } };
