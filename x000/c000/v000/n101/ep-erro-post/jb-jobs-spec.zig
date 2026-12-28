const reqs = @import("rq-reqs-make.zig"); pub const name = "ep-erro-post"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "us.i.posthog.com" }, .{ "proj", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/decide?v=3", .say = "up" }, .{ .name = "push", .meth = .post, .help = "type text", .argn = 2, .urlz = "https://{{c.host}}/i/v0/e/", .body = "{\"api_key\":\"{{c.proj}}\",\"event\":\"$exception\",\"distinct_id\":\"z000\",\"properties\":{\"$exception_list\":[{\"type\":\"{{1}}\",\"value\":\"{{2}}\"}]}}", .kind = .json, .say = "sent", .live = true } };
