const reqs = @import("rq-reqs-make.zig"); pub const name = "wc-webs-coly"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "prog", "colly-scrape" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "{{c.prog}} --help" }, .{ .name = "crwl", .meth = .exec, .help = "link", .argn = 1, .body = "{{c.prog}} {{1}}" } };
