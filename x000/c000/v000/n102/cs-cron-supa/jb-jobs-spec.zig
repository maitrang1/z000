const reqs = @import("rq-reqs-make.zig"); pub const name = "cs-cron-supa"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "dbur", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "psql\n{{c.dbur}}\n-Atc\nselect 1", .kind = .text, .say = "up" }, .{ .name = "list", .meth = .exec, .body = "psql\n{{c.dbur}}\n-Atc\nselect jobid,schedule,jobname from cron.job", .kind = .text }, .{ .name = "make", .meth = .exec, .help = "name whnz quer", .argn = 3, .body = "psql\n{{c.dbur}}\n-v\nn={{1}}\n-v\ns={{2}}\n-v\nq={{3}}\n-Atc\nselect cron.schedule(:'n',:'s',:'q')", .kind = .text, .live = true } };
