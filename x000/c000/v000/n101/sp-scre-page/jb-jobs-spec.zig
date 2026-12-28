const reqs = @import("rq-reqs-make.zig"); pub const name = "sp-scre-page"; pub const hint = " - put a Google API key with PageSpeed Insights on in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "www.googleapis.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-goog-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/pagespeedonline/v5/runPagespeed?url=https%3A%2F%2Fexample.com", .say = "up" }, .{ .name = "shot", .meth = .get, .help = "link", .argn = 1, .urlz = "https://{{c.host}}/pagespeedonline/v5/runPagespeed?url={{1}}", .pick = "lighthouseResult.audits.final-screenshot.details.data" } };
