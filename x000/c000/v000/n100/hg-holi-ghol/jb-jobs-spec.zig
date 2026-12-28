const reqs = @import("rq-reqs-make.zig"); pub const name = "hg-holi-ghol"; pub const hint = " - put a Google API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "www.googleapis.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/calendar/v3/calendars/en.usa%23holiday%40group.v.calendar.google.com/events?maxResults=1&key={{k}}", .say = "up" }, .{ .name = "list", .meth = .get, .help = "calendar from-rfc3339", .argn = 2, .urlz = "https://{{c.host}}/calendar/v3/calendars/{{1}}%23holiday%40group.v.calendar.google.com/events?singleEvents=true&orderBy=startTime&timeMin={{2}}&maxResults=30&key={{k}}", .pick = "items[]" } };
