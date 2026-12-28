const reqs = @import("rq-reqs-make.zig"); pub const name = "ta-trns-avia"; pub const hint = " - put an Aviationstack access key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.aviationstack.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/flights?limit=1&access_key={{k}}", .say = "up" }, .{ .name = "flig", .meth = .get, .help = "code", .argn = 1, .urlz = "https://{{c.host}}/v1/flights?flight_iata={{1}}&access_key={{k}}", .pick = "data" }, .{ .name = "port", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/v1/airports?search={{1}}&access_key={{k}}", .pick = "data" } };
