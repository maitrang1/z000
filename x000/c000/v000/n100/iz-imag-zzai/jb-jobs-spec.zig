const reqs = @import("rq-reqs-make.zig"); pub const name = "iz-imag-zzai"; pub const hint = " - put the Z.ai API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "modl", "cogview-3-flash" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.z.ai/api/paas/v4/models", .say = "up" }, .{ .name = "gene", .meth = .post, .help = "prmt", .argn = 1, .urlz = "https://api.z.ai/api/paas/v4/images/generations", .body = "{\"model\":\"{{c.modl}}\",\"prompt\":\"{{1}}\"}", .kind = .json, .pick = "data[].url" } };
