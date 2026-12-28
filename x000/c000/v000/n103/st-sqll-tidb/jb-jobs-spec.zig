const reqs = @import("rq-reqs-make.zig"); pub const name = "st-sqll-tidb"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "tool", "curl" }, .{ "cred", "" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "{{c.tool}} --version" }, .{ .name = "list", .meth = .exec, .body = "{{c.tool}} --silent --show-error --fail --digest --netrc-file {{c.cred}} https://serverless.tidbapi.com/v1beta1/clusters" }, .{ .name = "getz", .meth = .exec, .help = "iden", .argn = 1, .body = "{{c.tool}} --silent --show-error --fail --digest --netrc-file {{c.cred}} https://serverless.tidbapi.com/v1beta1/clusters/{{1}}" } };
