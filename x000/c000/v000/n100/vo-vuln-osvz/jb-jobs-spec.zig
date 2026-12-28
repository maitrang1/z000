const reqs = @import("rq-reqs-make.zig"); pub const name = "vo-vuln-osvz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.osv.dev" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/vulns/GHSA-jfh8-c2jp-5v3q", .say = "up" }, .{ .name = "chek", .meth = .post, .help = "ecosystem name version", .argn = 3, .urlz = "https://{{c.host}}/v1/query", .body = "{\"version\":\"{{3}}\",\"package\":{\"name\":\"{{2}}\",\"ecosystem\":\"{{1}}\"}}", .kind = .json }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/v1/vulns/{{1}}", .pick = "summary" } };
