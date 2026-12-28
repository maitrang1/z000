const reqs = @import("rq-reqs-make.zig"); pub const name = "ci-cont-ibmz"; pub const hint = " - put an IBM Cloud IAM access token (expires in 1h) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "hosn", "api.us-south.codeengine.cloud.ibm.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/v2/projects?limit=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.hosn}}/v2/projects" }, .{ .name = "apps", .meth = .get, .help = "proj", .argn = 1, .urlz = "https://{{c.hosn}}/v2/projects/{{1}}/apps" } };
