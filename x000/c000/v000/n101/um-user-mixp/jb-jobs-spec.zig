const reqs = @import("rq-reqs-make.zig"); pub const name = "um-user-mixp"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.mixpanel.com" }, .{ "toke", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/track?data=eyJldmVudCI6InN0YXQifQ%3D%3D&verbose=1", .say = "up" }, .{ .name = "push", .meth = .post, .help = "name user", .argn = 2, .urlz = "https://{{c.host}}/track?verbose=1", .body = "[{\"event\":\"{{1}}\",\"properties\":{\"token\":\"{{c.toke}}\",\"distinct_id\":\"{{2}}\"}}]", .kind = .json, .say = "sent", .live = true } };
