const reqs = @import("rq-reqs-make.zig"); pub const name = "ap-airq-purp"; pub const hint = " - put a PurpleAir read API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.purpleair.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/keys", .say = "up" }, .{ .name = "sens", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/v1/sensors/{{1}}" }, .{ .name = "area", .meth = .get, .help = "nwln nwlt seln selt", .argn = 4, .urlz = "https://{{c.host}}/v1/sensors?fields=name,pm2.5,latitude,longitude&nwlng={{1}}&nwlat={{2}}&selng={{3}}&selat={{4}}" } };
