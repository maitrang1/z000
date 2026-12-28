const reqs = @import("rq-reqs-make.zig"); pub const name = "dx-docs-xwik"; pub const hint = " - put user:password in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/xwiki/rest/wikis?media=json", .say = "up" }, .{ .name = "page", .meth = .get, .help = "space name", .argn = 2, .urlz = "https://{{c.host}}/xwiki/rest/wikis/xwiki/spaces/{{1}}/pages/{{2}}?media=json" }, .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/xwiki/rest/wikis/query?q={{1}}&media=json" } };
