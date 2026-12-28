const reqs = @import("rq-reqs-make.zig"); pub const name = "fo-food-obpf"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://world.openbeautyfacts.org/api/v2/product/3560070791460.json", .say = "up" }, .{ .name = "beau", .meth = .get, .help = "code", .argn = 1, .urlz = "https://world.openbeautyfacts.org/api/v2/product/{{1}}.json" }, .{ .name = "petz", .meth = .get, .help = "code", .argn = 1, .urlz = "https://world.openpetfoodfacts.org/api/v2/product/{{1}}.json" } };
