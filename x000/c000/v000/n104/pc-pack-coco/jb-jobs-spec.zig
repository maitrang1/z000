const reqs = @import("rq-reqs-make.zig"); pub const name = "pc-pack-coco"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://trunk.cocoapods.org/api/v1/pods/AFNetworking", .say = "up" }, .{ .name = "info", .meth = .get, .help = "name", .argn = 1, .urlz = "https://trunk.cocoapods.org/api/v1/pods/{{1}}" } };
