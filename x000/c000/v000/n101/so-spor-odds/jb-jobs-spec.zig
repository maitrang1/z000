const reqs = @import("rq-reqs-make.zig"); pub const name = "so-spor-odds"; pub const hint = " - put a The Odds API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.the-odds-api.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v4/sports/?apiKey={{k}}", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v4/sports/?apiKey={{k}}" }, .{ .name = "oddz", .meth = .get, .help = "sprt regn", .argn = 2, .urlz = "https://{{c.host}}/v4/sports/{{1}}/odds/?regions={{2}}&markets=h2h&apiKey={{k}}" } };
