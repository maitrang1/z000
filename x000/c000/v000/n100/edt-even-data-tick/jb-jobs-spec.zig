const reqs = @import("rq-reqs-make.zig"); pub const name = "edt-even-data-tick"; pub const hint = " - put the consumer key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "app.ticketmaster.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/discovery/v2/events.json?size=1&apikey={{k}}", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://{{c.host}}/discovery/v2/events.json?size=20&keyword={{1}}&apikey={{k}}", .pick = "_embedded.events[].name" } };
