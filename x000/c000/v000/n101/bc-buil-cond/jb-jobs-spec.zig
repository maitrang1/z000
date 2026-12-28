const reqs = @import("rq-reqs-make.zig"); pub const name = "bc-buil-cond"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.anaconda.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/package/conda-forge/zlib", .say = "up" }, .{ .name = "info", .meth = .get, .help = "pack", .argn = 1, .urlz = "https://{{c.host}}/package/conda-forge/{{1}}", .pick = "latest_version" }, .{ .name = "list", .meth = .get, .help = "pack", .argn = 1, .urlz = "https://{{c.host}}/package/conda-forge/{{1}}/files" } };
