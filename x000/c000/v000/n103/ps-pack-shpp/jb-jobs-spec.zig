const reqs = @import("rq-reqs-make.zig"); pub const name = "ps-pack-shpp"; pub const hint = " - put a Shippo API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.goshippo.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "ShippoToken {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/carrier_accounts?results=1", .say = "up" }, .{ .name = "trak", .meth = .get, .help = "carrier number", .argn = 2, .urlz = "https://{{c.host}}/tracks/{{1}}/{{2}}", .pick = "tracking_status" } };
