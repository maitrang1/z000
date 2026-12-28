const reqs = @import("rq-reqs-make.zig"); pub const name = "dm-desi-merm"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "mermaid.ink" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/img/Z3JhcGggVEQ7IEEtLT5C", .say = "up" }, .{ .name = "link", .meth = .emit, .help = "file", .argn = 1, .body = "https://mermaid.ink/img/{{b1}}\n", .kind = .text }, .{ .name = "down", .meth = .get, .help = "code out-file", .argn = 2, .urlz = "https://{{c.host}}/img/{{1}}", .save = 2 } };
