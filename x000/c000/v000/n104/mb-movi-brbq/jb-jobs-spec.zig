const reqs = @import("rq-reqs-make.zig"); pub const name = "mb-movi-brbq"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.breakingbadquotes.xyz" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "quot", .meth = .get, .urlz = "https://{{c.host}}/v1/quotes" }, .{ .name = "many", .meth = .get, .help = "numb", .argn = 1, .urlz = "https://{{c.host}}/v1/quotes/{{1}}" } };
