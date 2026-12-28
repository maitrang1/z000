const reqs = @import("rq-reqs-make.zig"); pub const name = "sc-scre-capt"; pub const hint = " - put the CaptureKit access key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.capturekit.dev/", .say = "up" }, .{ .name = "shot", .meth = .get, .help = "link outp", .argn = 2, .urlz = "https://api.capturekit.dev/capture?url={{1}}&access_key={{k}}", .save = 2 } };
