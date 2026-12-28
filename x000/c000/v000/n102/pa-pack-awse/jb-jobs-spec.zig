const reqs = @import("rq-reqs-make.zig"); pub const name = "pa-pack-awse"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://public.ecr.aws/token/", .say = "up" }, .{ .name = "emit", .meth = .emit, .help = "repo tagz", .argn = 2, .urlz = "public.ecr.aws/{{1}}:{{2}}\\n" }, .{ .name = "list", .meth = .exec, .body = "aws\necr-public\ndescribe-repositories\n--region\nus-east-1", .kind = .text } };
