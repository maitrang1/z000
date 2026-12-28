const reqs = @import("rq-reqs-make.zig"); pub const name = "ff-form-forx"; pub const hint = " - put the Formaloo API key and JWT token as KEY:TOKEN in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k1}}" }, .{ "authorization", "JWT {{k2}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.formaloo.net/v3.0/forms/", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.formaloo.net/v3.0/forms/" }, .{ .name = "rows", .meth = .get, .help = "slug", .argn = 1, .urlz = "https://api.formaloo.net/v3.0/forms/{{1}}/rows/" } };
