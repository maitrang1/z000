const reqs = @import("rq-reqs-make.zig"); pub const name = "ba-book-alqu"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.alquran.cloud" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/meta", .say = "up" }, .{ .name = "ayah", .meth = .get, .help = "refz", .argn = 1, .urlz = "https://{{c.host}}/v1/ayah/{{1}}/en.asad", .pick = "data.text" }, .{ .name = "sura", .meth = .get, .help = "numb", .argn = 1, .urlz = "https://{{c.host}}/v1/surah/{{1}}" }, .{ .name = "srch", .meth = .get, .help = "word", .argn = 1, .urlz = "https://{{c.host}}/v1/search/{{1}}/all/en" } };
