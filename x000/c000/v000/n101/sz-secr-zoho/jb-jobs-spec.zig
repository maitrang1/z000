const reqs = @import("rq-reqs-make.zig"); pub const name = "sz-secr-zoho"; pub const hint = " - put a Zoho OAuth access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "vault.zoho.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Zoho-oauthtoken {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/rest/json/v1/secrets?isAsc=true&pageNum=0&rowPerPage=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/rest/json/v1/secrets?isAsc=true&pageNum=0&rowPerPage=50" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/api/rest/json/v1/secrets/{{1}}" } };
