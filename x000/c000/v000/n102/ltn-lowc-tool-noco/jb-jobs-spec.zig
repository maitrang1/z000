const reqs = @import("rq-reqs-make.zig"); pub const name = "ltn-lowc-tool-noco"; pub const hint = " - put the NocoDB API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "xc-token", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v2/meta/bases", .say = "up" }, .{ .name = "list", .meth = .get, .help = "tabl", .argn = 1, .urlz = "https://{{c.host}}/api/v2/tables/{{1}}/records?limit=50", .pick = "list[]" }, .{ .name = "make", .meth = .post, .help = "tabl json", .argn = 2, .urlz = "https://{{c.host}}/api/v2/tables/{{1}}/records", .body = "{{j2}}", .kind = .json, .live = true } };
