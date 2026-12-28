const reqs = @import("rq-reqs-make.zig"); pub const name = "ma-movi-anni"; pub const hint = " - put the Annict personal access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.annict.com/v1/works?per_page=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "titl", .argn = 1, .urlz = "https://api.annict.com/v1/works?filter_title={{1}}&per_page=20", .pick = "works[]" }, .{ .name = "list", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://api.annict.com/v1/episodes?filter_work_id={{1}}", .pick = "episodes[]" } };
