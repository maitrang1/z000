const reqs = @import("rq-reqs-make.zig"); pub const name = "he-hlth-ecdc"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "opendata.ecdc.europa.eu" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "case", .meth = .get, .help = "out", .argn = 1, .urlz = "https://{{c.host}}/covid19/nationalcasedeath/json/", .save = 1 }, .{ .name = "vacc", .meth = .get, .help = "out", .argn = 1, .urlz = "https://{{c.host}}/covid19/vaccine_tracker/json/", .save = 1 } };
