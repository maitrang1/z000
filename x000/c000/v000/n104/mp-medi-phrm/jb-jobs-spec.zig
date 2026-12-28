const reqs = @import("rq-reqs-make.zig"); pub const name = "mp-medi-phrm"; pub const hint = " - put a Photoroom API key (sandbox_ prefix for tests) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "image-api.photoroom.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "cutz", .meth = .get, .help = "link out", .argn = 2, .urlz = "https://{{c.host}}/v2/edit?removeBackground=true&imageUrl={{1}}", .save = 2, .live = true } };
