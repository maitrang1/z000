const reqs = @import("rq-reqs-make.zig"); pub const name = "dv-data-vatn"; pub const hint = " - put the vatnode API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.vatnode.dev/", .say = "up" }, .{ .name = "chek", .meth = .get, .help = "vati", .argn = 1, .urlz = "https://api.vatnode.dev/v1/vat/{{1}}" } };
