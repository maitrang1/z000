const reqs = @import("rq-reqs-make.zig"); pub const name = "hc-holi-cala"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "calapi.inadiutorium.cz" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "curr", .meth = .get, .urlz = "https://{{c.host}}/api/v0/en/calendars/general-en/today" }, .{ .name = "date", .meth = .get, .help = "year mont dayz", .argn = 3, .urlz = "https://{{c.host}}/api/v0/en/calendars/general-en/{{1}}/{{2}}/{{3}}" } };
