const reqs = @import("rq-reqs-make.zig"); pub const name = "ap-auto-para"; pub const hint = " - put a Parabola API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "parabola.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "runz", .meth = .post, .help = "flow", .argn = 1, .urlz = "https://{{c.host}}/api/v1/flows/{{1}}/runs", .body = "{}", .kind = .json, .live = true }, .{ .name = "link", .meth = .emit, .help = "flow", .argn = 1, .body = "https://parabola.io/app/flow/{{1}}\n", .kind = .text } };
