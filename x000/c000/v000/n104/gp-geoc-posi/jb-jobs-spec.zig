const reqs = @import("rq-reqs-make.zig"); pub const name = "gp-geoc-posi"; pub const hint = " - put the Positionstack access key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.positionstack.com/v1/forward?access_key={{k}}&query=London&limit=1", .say = "up" }, .{ .name = "forw", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://api.positionstack.com/v1/forward?access_key={{k}}&query={{1}}", .pick = "data[]" }, .{ .name = "revr", .meth = .get, .help = "latt lonn", .argn = 2, .urlz = "https://api.positionstack.com/v1/reverse?access_key={{k}}&query={{1}},{{2}}", .pick = "data[]" } };
