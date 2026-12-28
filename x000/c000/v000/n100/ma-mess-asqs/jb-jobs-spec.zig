const reqs = @import("rq-reqs-make.zig"); pub const name = "ma-mess-asqs"; pub const hint = " - put ACCESS_KEY_ID:SECRET_ACCESS_KEY in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "sqs.us-east-1.amazonaws.com" }, .{ "regn", "us-east-1" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "content-type", "application/x-amz-json-1.0" }, .{ "x-amz-target", "AmazonSQS.ListQueues" } };
pub const sign = @import("sg-sign-awsv.zig"); pub const serv = "sqs";
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .post, .urlz = "https://{{c.host}}/", .body = "{\"MaxResults\":1}", .kind = .json, .say = "up" }, .{ .name = "list", .meth = .post, .urlz = "https://{{c.host}}/", .body = "{\"MaxResults\":100}", .kind = .json } };
