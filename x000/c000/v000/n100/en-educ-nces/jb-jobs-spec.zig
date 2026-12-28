const reqs = @import("rq-reqs-make.zig"); pub const name = "en-educ-nces"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "nces.ed.gov" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/ipeds/datacenter/data/HD2023_Dict.zip", .say = "up" }, .{ .name = "data", .meth = .get, .help = "name out-zip", .argn = 2, .urlz = "https://{{c.host}}/ipeds/datacenter/data/{{1}}.zip", .save = 2 }, .{ .name = "dict", .meth = .get, .help = "name out-zip", .argn = 2, .urlz = "https://{{c.host}}/ipeds/datacenter/data/{{1}}_Dict.zip", .save = 2 } };
