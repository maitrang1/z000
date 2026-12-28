const reqs = @import("rq-reqs-make.zig"); pub const name = "mb-musi-band"; pub const hint = " - put the Bandsintown app id in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://rest.bandsintown.com/artists/muse?app_id={{k}}", .say = "up" }, .{ .name = "arti", .meth = .get, .help = "name", .argn = 1, .urlz = "https://rest.bandsintown.com/artists/{{1}}?app_id={{k}}" }, .{ .name = "evnt", .meth = .get, .help = "name", .argn = 1, .urlz = "https://rest.bandsintown.com/artists/{{1}}/events?app_id={{k}}" } };
