const reqs = @import("rq-reqs-make.zig"); pub const name = "ir-issu-requ"; pub const hint = " - put an RT auth token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "token {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/REST/2.0/rt", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/REST/2.0/tickets?query=Status%3D%27open%27", .pick = "items[]" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/REST/2.0/ticket/{{1}}" } };
