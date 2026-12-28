const reqs = @import("rq-reqs-make.zig"); pub const name = "dd-dyna-dese"; pub const hint = " - put the deSEC API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "doma", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Token {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://desec.io/api/v1/domains/", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://desec.io/api/v1/domains/{{c.doma}}/rrsets/" }, .{ .name = "putz", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://update.dedyn.io/?hostname={{c.doma}}&myipv4={{1}}", .live = true } };
