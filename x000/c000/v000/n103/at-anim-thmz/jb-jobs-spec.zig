const reqs = @import("rq-reqs-make.zig"); pub const name = "at-anim-thmz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.animethemes.moe" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/anime?page%5Bsize%5D=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/search?q={{1}}" }, .{ .name = "song", .meth = .get, .help = "anime-slug", .argn = 1, .urlz = "https://{{c.host}}/anime/{{1}}?include=animethemes.song", .pick = "anime.animethemes[].song.title" } };
