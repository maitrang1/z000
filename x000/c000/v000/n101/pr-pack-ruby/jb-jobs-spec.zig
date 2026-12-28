const reqs = @import("rq-reqs-make.zig"); pub const name = "pr-pack-ruby"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "rubygems.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/gems/rake.json", .say = "up" }, .{ .name = "info", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/api/v1/gems/{{1}}.json" }, .{ .name = "srch", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/api/v1/search.json?query={{1}}" }, .{ .name = "vers", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/api/v1/versions/{{1}}.json" } };
