const reqs = @import("rq-reqs-make.zig"); pub const name = "oh-open-harv"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "dataverse.harvard.edu" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/info/version", .say = "up" }, .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/api/search?q={{1}}&type=dataset&per_page=10", .pick = "data.items[].name" }, .{ .name = "getz", .meth = .get, .help = "doi", .argn = 1, .urlz = "https://{{c.host}}/api/datasets/:persistentId/?persistentId={{1}}" } };
