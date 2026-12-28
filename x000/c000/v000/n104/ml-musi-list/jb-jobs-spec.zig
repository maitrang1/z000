const reqs = @import("rq-reqs-make.zig"); pub const name = "ml-musi-list"; pub const hint = " - put the Listen Notes API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-ListenAPI-Key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://listen-api.listennotes.com/api/v2/genres", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://listen-api.listennotes.com/api/v2/search?q={{1}}", .pick = "results[]" } };
