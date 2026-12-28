const reqs = @import("rq-reqs-make.zig"); pub const name = "df-desi-figm"; pub const hint = " - put a personal access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.figma.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-Figma-Token", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/me", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "file-key", .argn = 1, .urlz = "https://{{c.host}}/v1/files/{{1}}?depth=2", .pick = "document.children[].name" }, .{ .name = "cmnt", .meth = .get, .help = "file-key", .argn = 1, .urlz = "https://{{c.host}}/v1/files/{{1}}/comments", .pick = "comments[].message" } };
