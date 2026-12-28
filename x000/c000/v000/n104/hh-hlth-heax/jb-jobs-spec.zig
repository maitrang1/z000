const reqs = @import("rq-reqs-make.zig"); pub const name = "hh-hlth-heax"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.healthcare.gov/api/glossary.json", .say = "up" }, .{ .name = "glos", .meth = .get, .urlz = "https://www.healthcare.gov/api/glossary.json" }, .{ .name = "arti", .meth = .get, .urlz = "https://www.healthcare.gov/api/articles.json" } };
