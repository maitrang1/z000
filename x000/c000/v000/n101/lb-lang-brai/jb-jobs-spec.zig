const reqs = @import("rq-reqs-make.zig"); pub const name = "lb-lang-brai"; pub const hint = " - put a Braintrust API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.braintrust.dev" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/project?limit=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v1/project" }, .{ .name = "push", .meth = .post, .help = "proj inpt outp", .argn = 3, .urlz = "https://{{c.host}}/v1/project_logs/{{1}}/insert", .body = "{\"events\":[{\"input\":\"{{2}}\",\"output\":\"{{3}}\"}]}", .kind = .json, .live = true } };
