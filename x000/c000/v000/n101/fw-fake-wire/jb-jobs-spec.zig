const reqs = @import("rq-reqs-make.zig"); pub const name = "fw-fake-wire"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "127.0.0.1:8080" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/__admin/health", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/__admin/mappings" }, .{ .name = "stub", .meth = .post, .help = "path json", .argn = 2, .urlz = "https://{{c.host}}/__admin/mappings", .body = "{\"request\":{\"method\":\"GET\",\"url\":\"{{1}}\"},\"response\":{\"status\":200,\"jsonBody\":{{j2}}}}", .kind = .json, .pick = "id", .live = true } };
