const reqs = @import("rq-reqs-make.zig"); pub const name = "ul-urls-lnkb"; pub const hint = " - put a Lnk.bio OAuth access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://lnk.bio/", .say = "up" }, .{ .name = "list", .meth = .post, .urlz = "https://lnk.bio/oauth/v1/lnk/list" }, .{ .name = "addz", .meth = .post, .help = "titl link", .argn = 2, .urlz = "https://lnk.bio/oauth/v1/lnk/add", .body = "title={{1}}&link={{2}}", .kind = .form, .say = "added", .live = true } };
