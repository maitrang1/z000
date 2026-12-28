const reqs = @import("rq-reqs-make.zig"); pub const name = "at-artx-tepa"; pub const hint = " - put the Te Papa API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://data.tepa.govt.nz/collection/search?q=kiwi&size=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://data.tepa.govt.nz/collection/search?q={{1}}", .pick = "results[]" }, .{ .name = "item", .meth = .get, .help = "idnt", .argn = 1, .urlz = "https://data.tepa.govt.nz/collection/object/{{1}}" } };
