const reqs = @import("rq-reqs-make.zig"); pub const name = "eg-envi-gfwd"; pub const hint = " - put a GFW API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "data-api.globalforestwatch.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/datasets?page[size]=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/datasets", .pick = "data[].dataset" }, .{ .name = "getz", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/dataset/{{1}}" } };
