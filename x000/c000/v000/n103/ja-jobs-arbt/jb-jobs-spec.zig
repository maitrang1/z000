const reqs = @import("rq-reqs-make.zig"); pub const name = "ja-jobs-arbt"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "rest.arbeitsagentur.de" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "jobboerse-jobsuche" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/jobboerse/jobsuche-service/pc/v4/jobs?was=koch&size=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "job place", .argn = 2, .urlz = "https://{{c.host}}/jobboerse/jobsuche-service/pc/v4/jobs?was={{1}}&wo={{2}}&size=20", .pick = "stellenangebote[].titel" } };
