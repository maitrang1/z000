const reqs = @import("rq-reqs-make.zig"); pub const name = "cd-code-devd"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "documents.devdocs.io" }, .{ "hosm", "devdocs.io" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosm}}/docs/docs.json", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.hosm}}/docs/docs.json", .pick = "[].slug" }, .{ .name = "indx", .meth = .get, .help = "slug", .argn = 1, .urlz = "https://{{c.host}}/{{1}}/index.json" }, .{ .name = "save", .meth = .get, .help = "slug out-file", .argn = 2, .urlz = "https://{{c.host}}/{{1}}/db.json", .save = 2 } };
