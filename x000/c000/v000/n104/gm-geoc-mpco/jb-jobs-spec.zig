const reqs = @import("rq-reqs-make.zig"); pub const name = "gm-geoc-mpco"; pub const hint = " - put a geocode.maps.co API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "geocode.maps.co" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/search?q={{1}}&api_key={{k}}" }, .{ .name = "revz", .meth = .get, .help = "lati long", .argn = 2, .urlz = "https://{{c.host}}/reverse?lat={{1}}&lon={{2}}&api_key={{k}}", .pick = "display_name" } };
