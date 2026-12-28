const reqs = @import("rq-reqs-make.zig"); pub const name = "nd-nosq-dyna"; pub const hint = " - put ACCESS_KEY_ID:SECRET_ACCESS_KEY in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "dynamodb.us-east-1.amazonaws.com" }, .{ "regn", "us-east-1" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "content-type", "application/x-amz-json-1.0" }, .{ "x-amz-target", "DynamoDB_20120810.ListTables" } };
pub const sign = @import("sg-sign-awsv.zig"); pub const serv = "dynamodb";
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .post, .urlz = "https://{{c.host}}/", .body = "{\"Limit\":1}", .kind = .json, .say = "up" }, .{ .name = "list", .meth = .post, .urlz = "https://{{c.host}}/", .body = "{\"Limit\":100}", .kind = .json, .pick = "TableNames[]" } };
