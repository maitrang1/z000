const reqs = @import("rq-reqs-make.zig"); pub const name = "cb-cdnz-boot"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "vers", "5.3.3" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "out.", .argn = 1, .urlz = "https://cdn.jsdelivr.net/npm/bootstrap@{{c.vers}}/dist/css/bootstrap.min.css", .save = 1 }, .{ .name = "emit", .meth = .emit, .body = "<link href=\"https://cdn.jsdelivr.net/npm/bootstrap@{{c.vers}}/dist/css/bootstrap.min.css\" rel=\"stylesheet\">\n", .kind = .text } };
