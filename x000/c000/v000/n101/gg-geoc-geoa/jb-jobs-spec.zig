const reqs = @import("rq-reqs-make.zig"); pub const name = "gg-geoc-geoa"; pub const hint = " - put a Geoapify API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.geoapify.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/geocode/search?text=Hanoi&limit=1&apiKey={{k}}", .say = "up" }, .{ .name = "srch", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/v1/geocode/search?text={{1}}&limit=5&format=json&apiKey={{k}}" }, .{ .name = "back", .meth = .get, .help = "lati long", .argn = 2, .urlz = "https://{{c.host}}/v1/geocode/reverse?lat={{1}}&lon={{2}}&format=json&apiKey={{k}}" } };
