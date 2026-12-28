const reqs = @import("rq-reqs-make.zig"); pub const name = "du-dict-urba"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.urbandictionary.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v0/define?term=hello", .say = "up" }, .{ .name = "defz", .meth = .get, .help = "word", .argn = 1, .urlz = "https://{{c.host}}/v0/define?term={{1}}", .pick = "list[].definition" } };
