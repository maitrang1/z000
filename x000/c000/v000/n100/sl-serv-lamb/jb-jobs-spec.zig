const reqs = @import("rq-reqs-make.zig"); pub const name = "sl-serv-lamb"; pub const hint = " - put ACCESS_KEY_ID:SECRET_ACCESS_KEY in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "lambda.us-east-1.amazonaws.com" }, .{ "regn", "us-east-1" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const sign = @import("sg-sign-awsv.zig"); pub const serv = "lambda";
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/2015-03-31/functions?MaxItems=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/2015-03-31/functions?MaxItems=50", .pick = "Functions[].FunctionName" }, .{ .name = "call", .meth = .post, .help = "name payload-json", .argn = 2, .urlz = "https://{{c.host}}/2015-03-31/functions/{{1}}/invocations", .body = "{{j2}}", .kind = .json, .live = true } };
