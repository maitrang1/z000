const reqs = @import("rq-reqs-make.zig"); pub const name = "pt-pers-taro"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "tarotapi.dev" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/cards/random?n=1", .say = "up" }, .{ .name = "draw", .meth = .get, .help = "count", .argn = 1, .urlz = "https://{{c.host}}/api/v1/cards/random?n={{1}}", .pick = "cards[].name" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/api/v1/cards/search?q={{1}}", .pick = "cards[].name" } };
