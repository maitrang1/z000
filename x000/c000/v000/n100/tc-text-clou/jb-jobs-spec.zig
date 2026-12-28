const reqs = @import("rq-reqs-make.zig"); pub const name = "tc-text-clou"; pub const hint = " - put a Cloudflare API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.cloudflare.com" }, .{ "acct", "" }, .{ "modl", "@cf/baai/bge-m3" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/client/v4/accounts/{{c.acct}}/ai/models/search?per_page=1", .say = "up" }, .{ .name = "embd", .meth = .post, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/client/v4/accounts/{{c.acct}}/ai/run/{{c.modl}}", .body = "{\"text\":[\"{{1}}\"]}", .kind = .json, .pick = "result.data[]" } };
