const reqs = @import("rq-reqs-make.zig"); pub const name = "ff-form-fill"; pub const hint = " - put the Fillout API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.fillout.com/v1/api/forms", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.fillout.com/v1/api/forms" }, .{ .name = "getz", .meth = .get, .help = "form", .argn = 1, .urlz = "https://api.fillout.com/v1/api/forms/{{1}}/submissions" } };
