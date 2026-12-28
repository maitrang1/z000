const reqs = @import("rq-reqs-make.zig"); pub const name = "wo-weat-owmp"; pub const hint = " - put an API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.openweathermap.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/data/2.5/weather?q=Hanoi&appid={{k}}", .say = "up" }, .{ .name = "curr", .meth = .get, .help = "city", .argn = 1, .urlz = "https://{{c.host}}/data/2.5/weather?q={{1}}&units=metric&appid={{k}}", .pick = "main" }, .{ .name = "fore", .meth = .get, .help = "city", .argn = 1, .urlz = "https://{{c.host}}/data/2.5/forecast?q={{1}}&units=metric&appid={{k}}", .pick = "list[]" } };
