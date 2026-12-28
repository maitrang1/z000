const reqs = @import("rq-reqs-make.zig"); pub const name = "tg-tunl-ghub"; pub const hint = " - put a GitHub personal access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.github.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/user/codespaces?per_page=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/user/codespaces", .pick = "codespaces[].name" }, .{ .name = "urlz", .meth = .emit, .help = "codespace port", .argn = 2, .body = "https://{{1}}-{{2}}.app.github.dev\n", .kind = .text } };
