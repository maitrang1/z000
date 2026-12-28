const reqs = @import("rq-reqs-make.zig"); pub const name = "mm-malw-malw"; pub const hint = " - put the abuse.ch Auth-Key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "Auth-Key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .post, .urlz = "https://mb-api.abuse.ch/api/v1/", .body = "query=get_recent&selector=time", .kind = .form, .say = "up" }, .{ .name = "hash", .meth = .post, .help = "hash", .argn = 1, .urlz = "https://mb-api.abuse.ch/api/v1/", .body = "query=get_info&hash={{1}}", .kind = .form }, .{ .name = "link", .meth = .post, .help = "link", .argn = 1, .urlz = "https://urlhaus-api.abuse.ch/v1/url/", .body = "url={{1}}", .kind = .form } };
