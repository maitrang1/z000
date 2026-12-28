const reqs = @import("rq-reqs-make.zig"); pub const name = "gf-govt-fede"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.federalregister.gov/api/v1/agencies", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://www.federalregister.gov/api/v1/documents.json?conditions%5Bterm%5D={{1}}&per_page=20", .pick = "results[]" }, .{ .name = "getz", .meth = .get, .help = "numb", .argn = 1, .urlz = "https://www.federalregister.gov/api/v1/documents/{{1}}.json" } };
