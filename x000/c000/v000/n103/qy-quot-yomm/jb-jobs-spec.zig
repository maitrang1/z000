const reqs = @import("rq-reqs-make.zig"); pub const name = "qy-quot-yomm"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "www.yomama-jokes.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/jokes/random/", .say = "up" }, .{ .name = "joke", .meth = .get, .urlz = "https://{{c.host}}/api/v1/jokes/random/", .pick = "joke" } };
