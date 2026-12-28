const reqs = @import("rq-reqs-make.zig"); pub const name = "ms-mock-stop"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "proj", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://stoplight.io/", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "path", .argn = 1, .urlz = "https://stoplight.io/mocks/{{c.proj}}/{{p1}}" }, .{ .name = "make", .meth = .post, .help = "path json", .argn = 2, .urlz = "https://stoplight.io/mocks/{{c.proj}}/{{p1}}", .body = "{{j2}}", .kind = .json, .live = true } };
