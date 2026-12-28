const reqs = @import("rq-reqs-make.zig"); pub const name = "hh-holi-holi"; pub const hint = " - put a Holiday API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "holidayapi.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/countries?key={{k}}&country=US", .say = "up" }, .{ .name = "list", .meth = .get, .help = "country year", .argn = 2, .urlz = "https://{{c.host}}/v1/holidays?key={{k}}&country={{1}}&year={{2}}", .pick = "holidays[].name" } };
