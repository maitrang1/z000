const reqs = @import("rq-reqs-make.zig"); pub const name = "fb-food-brew"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.openbrewerydb.org/v1/breweries/meta", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://api.openbrewerydb.org/v1/breweries/search?query={{1}}" }, .{ .name = "city", .meth = .get, .help = "name", .argn = 1, .urlz = "https://api.openbrewerydb.org/v1/breweries?by_city={{1}}" } };
