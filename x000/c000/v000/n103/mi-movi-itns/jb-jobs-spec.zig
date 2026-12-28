const reqs = @import("rq-reqs-make.zig"); pub const name = "mi-movi-itns"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "itunes.apple.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/search?term=up&media=movie&limit=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/search?term={{1}}&media=movie&limit=20", .pick = "results[].trackName" }, .{ .name = "look", .meth = .get, .help = "id", .argn = 1, .urlz = "https://{{c.host}}/lookup?id={{1}}", .pick = "results[]" } };
