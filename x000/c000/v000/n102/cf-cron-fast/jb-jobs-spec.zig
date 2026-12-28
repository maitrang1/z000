const reqs = @import("rq-reqs-make.zig"); pub const name = "cf-cron-fast"; pub const hint = " - put the FastCron API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://app.fastcron.com/api/v1/cron_list?token={{k}}", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://app.fastcron.com/api/v1/cron_list?token={{k}}", .pick = "data[]" }, .{ .name = "make", .meth = .get, .help = "link expr", .argn = 2, .urlz = "https://app.fastcron.com/api/v1/cron_add?token={{k}}&url={{1}}&expression={{2}}", .live = true } };
