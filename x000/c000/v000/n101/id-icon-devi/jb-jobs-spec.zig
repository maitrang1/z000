const reqs = @import("rq-reqs-make.zig"); pub const name = "id-icon-devi"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "cdn.jsdelivr.net" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/gh/devicons/devicon@latest/devicon.json", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/gh/devicons/devicon@latest/devicon.json" }, .{ .name = "getz", .meth = .get, .help = "name vrnt outf", .argn = 3, .urlz = "https://{{c.host}}/gh/devicons/devicon@latest/icons/{{1}}/{{1}}-{{2}}.svg", .save = 3 } };
