const reqs = @import("rq-reqs-make.zig"); pub const name = "o4-obje-4evr"; pub const hint = " - put ACCESS_KEY:SECRET_KEY in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "endpoint.4everland.co" }, .{ "regn", "us-east-1" }, .{ "buck", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const sign = @import("sg-sign-awsv.zig"); pub const serv = "s3";
pub const jobs = [_]reqs.Jobz{ .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/{{c.buck}}?list-type=2" }, .{ .name = "pull", .meth = .get, .help = "name out-file", .argn = 2, .urlz = "https://{{c.host}}/{{c.buck}}/{{1}}", .save = 2 }, .{ .name = "push", .meth = .put, .help = "name file", .argn = 2, .urlz = "https://{{c.host}}/{{c.buck}}/{{1}}", .body = "2", .kind = .file, .live = true, .say = "ok" } };
