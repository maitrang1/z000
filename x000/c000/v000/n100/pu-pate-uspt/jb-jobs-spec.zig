const reqs = @import("rq-reqs-make.zig"); pub const name = "pu-pate-uspt"; pub const hint = " - put a USPTO ODP API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.uspto.gov" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/patent/applications/search?q=laser&limit=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/api/v1/patent/applications/search?q={{1}}&limit=20", .pick = "patentFileWrapperDataBag[].applicationMetaData.inventionTitle" } };
