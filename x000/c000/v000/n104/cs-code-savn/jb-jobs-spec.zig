const reqs = @import("rq-reqs-make.zig"); pub const name = "cs-code-savn"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "git.savannah.gnu.org" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "refs", .meth = .exec, .help = "name", .argn = 1, .body = "git ls-remote https://{{c.host}}/git/{{1}}.git" } };
