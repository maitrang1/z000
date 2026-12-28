const reqs = @import("rq-reqs-make.zig"); pub const name = "of-open-figs"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.figshare.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/articles?page_size=1", .say = "up" }, .{ .name = "srch", .meth = .post, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/v2/articles/search", .body = "{\"search_for\":\"{{1}}\",\"page_size\":10}", .kind = .json }, .{ .name = "info", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/v2/articles/{{1}}" } };
