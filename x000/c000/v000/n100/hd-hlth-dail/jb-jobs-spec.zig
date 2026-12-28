const reqs = @import("rq-reqs-make.zig"); pub const name = "hd-hlth-dail"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "dailymed.nlm.nih.gov" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/dailymed/services/v2/drugnames.json?pagesize=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/dailymed/services/v2/spls.json?drug_name={{1}}&pagesize=10", .pick = "data[].title" }, .{ .name = "getz", .meth = .get, .help = "setid", .argn = 1, .urlz = "https://{{c.host}}/dailymed/services/v2/spls/{{1}}.xml" } };
