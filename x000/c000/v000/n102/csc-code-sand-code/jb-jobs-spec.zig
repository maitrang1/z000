const reqs = @import("rq-reqs-make.zig"); pub const name = "csc-code-sand-code"; pub const hint = " - put the CodeSandbox API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.codesandbox.io/meta/info", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.codesandbox.io/sandbox" }, .{ .name = "make", .meth = .post, .help = "iden", .argn = 1, .urlz = "https://api.codesandbox.io/sandbox/{{1}}/fork", .body = "{}", .kind = .json, .pick = "data.id", .live = true } };
