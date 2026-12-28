const reqs = @import("rq-reqs-make.zig"); pub const name = "df-dict-free"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.dictionaryapi.dev" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v2/entries/en/test", .say = "up" }, .{ .name = "look", .meth = .get, .help = "word", .argn = 1, .urlz = "https://{{c.host}}/api/v2/entries/en/{{1}}" } };
