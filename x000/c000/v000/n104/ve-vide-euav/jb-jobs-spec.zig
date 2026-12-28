const reqs = @import("rq-reqs-make.zig"); pub const name = "ve-vide-euav"; pub const hint = " - put a Europeana API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.europeana.eu" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/record/v2/search.json?wskey={{k}}&query={{1}}&qf=TYPE:VIDEO" } };
