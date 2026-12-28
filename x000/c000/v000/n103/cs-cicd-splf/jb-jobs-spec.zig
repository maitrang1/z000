const reqs = @import("rq-reqs-make.zig"); pub const name = "cs-cicd-splf"; pub const hint = " - put a Spacelift API token (JWT) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .post, .urlz = "https://{{c.hosn}}/graphql", .body = "{\"query\":\"{viewer{id}}\"}", .kind = .json, .say = "up" }, .{ .name = "list", .meth = .post, .urlz = "https://{{c.hosn}}/graphql", .body = "{\"query\":\"{stacks{id state}}\"}", .kind = .json, .pick = "data.stacks[]" } };
