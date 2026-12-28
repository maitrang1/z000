const reqs = @import("rq-reqs-make.zig"); pub const name = "pb-pate-bulk"; pub const hint = " - put a USPTO Open Data Portal API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.uspto.gov" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/datasets/products/search?q=patent&limit=1", .say = "up" }, .{ .name = "srch", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/api/v1/datasets/products/search?q={{1}}&limit=10" }, .{ .name = "info", .meth = .get, .help = "prod", .argn = 1, .urlz = "https://{{c.host}}/api/v1/datasets/products/{{1}}" } };
