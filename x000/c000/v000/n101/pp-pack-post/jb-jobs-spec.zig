const reqs = @import("rq-reqs-make.zig"); pub const name = "pp-pack-post"; pub const hint = " - put a La Poste Okapi key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.laposte.fr" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-okapi-key", "{{k}}" }, .{ "accept", "application/json" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/suivi/v2/idships/6A12345678901?lang=en_GB", .say = "up" }, .{ .name = "trck", .meth = .get, .help = "numb", .argn = 1, .urlz = "https://{{c.host}}/suivi/v2/idships/{{1}}?lang=en_GB" } };
