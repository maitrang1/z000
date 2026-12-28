const reqs = @import("rq-reqs-make.zig"); pub const name = "pj-pack-jfrg"; pub const hint = " - put a JFrog access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/artifactory/api/system/ping", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.hosn}}/artifactory/api/repositories", .pick = "[].key" }, .{ .name = "find", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.hosn}}/artifactory/api/search/artifact?name={{1}}", .pick = "results[].uri" } };
