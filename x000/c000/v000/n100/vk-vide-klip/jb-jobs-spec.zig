const reqs = @import("rq-reqs-make.zig"); pub const name = "vk-vide-klip"; pub const hint = " - put the Klipy app key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.klipy.com/api/v1/{{k}}/gifs/trending?per_page=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://api.klipy.com/api/v1/{{k}}/gifs/search?q={{1}}&per_page=20" }, .{ .name = "tren", .meth = .get, .urlz = "https://api.klipy.com/api/v1/{{k}}/gifs/trending?per_page=20" } };
