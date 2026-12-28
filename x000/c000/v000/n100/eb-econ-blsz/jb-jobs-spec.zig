const reqs = @import("rq-reqs-make.zig"); pub const name = "eb-econ-blsz"; pub const hint = " - put the BLS registration key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.bls.gov/publicAPI/v2/surveys?registrationkey={{k}}", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "seri", .argn = 1, .urlz = "https://api.bls.gov/publicAPI/v2/timeseries/data/{{1}}?registrationkey={{k}}", .pick = "Results.series[].data[]" } };
