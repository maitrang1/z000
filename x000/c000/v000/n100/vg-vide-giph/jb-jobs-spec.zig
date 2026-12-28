const reqs = @import("rq-reqs-make.zig"); pub const name = "vg-vide-giph"; pub const hint = " - put a Giphy API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.giphy.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/gifs/trending?api_key={{k}}&limit=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/v1/gifs/search?api_key={{k}}&q={{1}}&limit=10", .pick = "data[].url" }, .{ .name = "hotz", .meth = .get, .urlz = "https://{{c.host}}/v1/gifs/trending?api_key={{k}}&limit=10", .pick = "data[].url" } };
