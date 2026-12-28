const reqs = @import("rq-reqs-make.zig"); pub const name = "im-icon-msym"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "fonts.gstatic.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/s/i/short-term/release/materialsymbolsoutlined/home/default/24px.svg", .say = "up" }, .{ .name = "pull", .meth = .get, .help = "name out.svg", .argn = 2, .urlz = "https://{{c.host}}/s/i/short-term/release/materialsymbolsoutlined/{{1}}/default/24px.svg", .save = 2 } };
