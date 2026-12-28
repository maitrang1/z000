const reqs = @import("rq-reqs-make.zig"); pub const name = "mg-mock-getp"; pub const hint = " - put your pantry id in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://getpantry.cloud/apiv1/pantry/{{k}}", .say = "up" }, .{ .name = "read", .meth = .get, .help = "bskt", .argn = 1, .urlz = "https://getpantry.cloud/apiv1/pantry/{{k}}/basket/{{1}}" }, .{ .name = "save", .meth = .post, .help = "bskt json", .argn = 2, .urlz = "https://getpantry.cloud/apiv1/pantry/{{k}}/basket/{{1}}", .body = "{{j2}}", .kind = .json, .say = "stored", .live = true } };
