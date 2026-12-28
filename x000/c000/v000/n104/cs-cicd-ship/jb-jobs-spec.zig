const reqs = @import("rq-reqs-make.zig"); pub const name = "cs-cicd-ship"; pub const hint = " - put the Shipfox API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.shipfox.io/", .say = "up" }, .{ .name = "yaml", .meth = .emit, .body = "runs-on: shipfox-2vcpu-ubuntu-2404", .kind = .text } };
