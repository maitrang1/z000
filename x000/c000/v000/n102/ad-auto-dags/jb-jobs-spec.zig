const reqs = @import("rq-reqs-make.zig"); pub const name = "ad-auto-dags"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "dagster\n--version", .kind = .text }, .{ .name = "list", .meth = .exec, .body = "dagster\njob\nlist", .kind = .text }, .{ .name = "runz", .meth = .exec, .help = "path name", .argn = 2, .body = "dagster\njob\nexecute\n-f\n{{1}}\n-j\n{{2}}", .kind = .text, .live = true } };
