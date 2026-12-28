const reqs = @import("rq-reqs-make.zig"); pub const name = "og-open-geon"; pub const hint = " - put your GeoNames username in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "secure.geonames.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/searchJSON?q={{1}}&maxRows=10&username={{k}}" }, .{ .name = "near", .meth = .get, .help = "lati long", .argn = 2, .urlz = "https://{{c.host}}/findNearbyPlaceNameJSON?lat={{1}}&lng={{2}}&username={{k}}" } };
