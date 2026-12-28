const reqs = @import("rq-reqs-make.zig"); pub const name = "cd-cert-digi"; pub const hint = " - put a DigitalOcean API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.digitalocean.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/account", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v2/certificates" }, .{ .name = "make", .meth = .post, .help = "name doma", .argn = 2, .urlz = "https://{{c.host}}/v2/certificates", .body = "{\"name\":\"{{1}}\",\"type\":\"lets_encrypt\",\"dns_names\":[\"{{2}}\"]}", .kind = .json, .live = true } };
