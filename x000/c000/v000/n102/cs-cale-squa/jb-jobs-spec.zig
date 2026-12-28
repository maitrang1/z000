const reqs = @import("rq-reqs-make.zig"); pub const name = "cs-cale-squa"; pub const hint = " - put the Square access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "connect.squareup.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/locations", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v2/bookings", .pick = "bookings[]" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/v2/bookings/{{1}}" } };
