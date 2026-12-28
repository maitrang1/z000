const reqs = @import("rq-reqs-make.zig"); pub const name = "fm-feat-mixp"; pub const hint = " - put the project token as \"token:\" (token then a colon) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.mixpanel.com" }, .{ "proj", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/flags/definitions?token={{k1}}&project_id={{c.proj}}", .say = "up" }, .{ .name = "eval", .meth = .get, .help = "user", .argn = 1, .urlz = "https://{{c.host}}/flags?context=%7B%22distinct_id%22%3A%22{{1}}%22%7D&token={{k1}}" } };
