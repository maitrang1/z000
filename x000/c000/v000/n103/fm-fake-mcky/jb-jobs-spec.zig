const reqs = @import("rq-reqs-make.zig"); pub const name = "fm-fake-mcky"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "hosn", "api.mocky.io" }, .{ "hosr", "run.mocky.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "getz", .meth = .get, .help = "mock-id", .argn = 1, .urlz = "https://{{c.hosr}}/v3/{{1}}" }, .{ .name = "make", .meth = .post, .help = "content-text secret-word", .argn = 2, .urlz = "https://{{c.hosn}}/api/mock", .body = "{\"status\":200,\"content\":\"{{1}}\",\"content_type\":\"text/plain\",\"charset\":\"UTF-8\",\"secret\":\"{{2}}\"}", .kind = .json, .pick = "link", .live = true } };
