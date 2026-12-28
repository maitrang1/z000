const reqs = @import("rq-reqs-make.zig"); pub const name = "cf-code-fire"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "gcloud\nfirebase\ntest\nandroid\nmodels\nlist\n--limit=1", .kind = .text, .say = "up" }, .{ .name = "list", .meth = .exec, .body = "gcloud\nfirebase\ntest\nandroid\nmodels\nlist", .kind = .text }, .{ .name = "runz", .meth = .exec, .help = "path", .argn = 1, .body = "gcloud\nfirebase\ntest\nandroid\nrun\n--type=robo\n--app={{1}}", .kind = .text, .live = true } };
