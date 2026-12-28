const reqs = @import("rq-reqs-make.zig"); pub const name = "wd-webs-duck"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.duckduckgo.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/?q=zig&format=json&no_html=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/?q={{1}}&format=json&no_html=1&skip_disambig=1", .pick = "AbstractText" }, .{ .name = "more", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/?q={{1}}&format=json&no_html=1" } };
