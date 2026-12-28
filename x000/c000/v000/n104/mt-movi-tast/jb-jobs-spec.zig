const reqs = @import("rq-reqs-make.zig"); pub const name = "mt-movi-tast"; pub const hint = " - put a TasteDive API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "tastedive.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/similar?q=movie:Dune&limit=1&k={{k}}", .say = "up" }, .{ .name = "like", .meth = .get, .help = "text type", .argn = 2, .urlz = "https://{{c.host}}/api/similar?q={{1}}&type={{2}}&limit=10&k={{k}}" } };
