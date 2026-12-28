const reqs = @import("rq-reqs-make.zig"); pub const name = "kg-keys-getp"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "pant", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://getpantry.cloud/apiv1/pantry/{{c.pant}}", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "name", .argn = 1, .urlz = "https://getpantry.cloud/apiv1/pantry/{{c.pant}}/basket/{{1}}" }, .{ .name = "putz", .meth = .post, .help = "name json", .argn = 2, .urlz = "https://getpantry.cloud/apiv1/pantry/{{c.pant}}/basket/{{1}}", .body = "{{j2}}", .kind = .json, .say = "stored", .live = true } };
