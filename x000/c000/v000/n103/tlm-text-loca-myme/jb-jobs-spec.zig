const reqs = @import("rq-reqs-make.zig"); pub const name = "tlm-text-loca-myme"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.mymemory.translated.net" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/get?q=hello&langpair=en%7Cfr", .say = "up" }, .{ .name = "tran", .meth = .get, .help = "from to text", .argn = 3, .urlz = "https://{{c.host}}/get?q={{3}}&langpair={{1}}%7C{{2}}", .pick = "responseData.translatedText" } };
