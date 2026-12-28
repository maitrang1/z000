const reqs = @import("rq-reqs-make.zig"); pub const name = "gt-geoc-tomt"; pub const hint = " - put the TomTom API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.tomtom.com/search/2/geocode/london.json?limit=1&key={{k}}", .say = "up" }, .{ .name = "find", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://api.tomtom.com/search/2/geocode/{{1}}.json?limit=10&key={{k}}", .pick = "results[]" }, .{ .name = "revz", .meth = .get, .help = "latt long", .argn = 2, .urlz = "https://api.tomtom.com/search/2/reverseGeocode/{{1}},{{2}}.json?key={{k}}", .pick = "addresses[]" } };
