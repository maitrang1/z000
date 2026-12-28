const reqs = @import("rq-reqs-make.zig"); pub const name = "ha-holi-abst"; pub const hint = " - put an Abstract Holidays API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "holidays.abstractapi.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/?api_key={{k}}&country=US&year=2026&month=1&day=1", .say = "up" }, .{ .name = "dayz", .meth = .get, .help = "land year mont dayn", .argn = 4, .urlz = "https://{{c.host}}/v1/?api_key={{k}}&country={{1}}&year={{2}}&month={{3}}&day={{4}}" } };
