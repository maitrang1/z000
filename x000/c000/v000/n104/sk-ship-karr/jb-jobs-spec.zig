const reqs = @import("rq-reqs-make.zig"); pub const name = "sk-ship-karr"; pub const hint = " - put the Karrio API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.karrio.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Token {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/carriers", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v1/shipments", .pick = "results[]" }, .{ .name = "trak", .meth = .get, .help = "carr numb", .argn = 2, .urlz = "https://{{c.host}}/v1/trackers/{{1}}/{{2}}" } };
