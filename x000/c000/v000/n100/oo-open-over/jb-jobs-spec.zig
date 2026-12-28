const reqs = @import("rq-reqs-make.zig"); pub const name = "oo-open-over"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://overpass-api.de/api/status", .say = "up" }, .{ .name = "find", .meth = .post, .help = "quer", .argn = 1, .urlz = "https://overpass-api.de/api/interpreter", .body = "data={{1}}", .kind = .form }, .{ .name = "near", .meth = .post, .help = "name latt long", .argn = 3, .urlz = "https://overpass-api.de/api/interpreter", .body = "data=%5Bout%3Ajson%5D%3Bnode%5Bamenity%3D{{1}}%5D(around%3A1000%2C{{2}}%2C{{3}})%3Bout%2050%3B", .kind = .form, .pick = "elements[]" } };
