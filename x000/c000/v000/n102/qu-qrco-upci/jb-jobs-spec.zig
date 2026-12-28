const reqs = @import("rq-reqs-make.zig"); pub const name = "qu-qrco-upci"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.upcitemdb.com/prod/trial/lookup?upc=4002293401102", .say = "up" }, .{ .name = "look", .meth = .get, .help = "code", .argn = 1, .urlz = "https://api.upcitemdb.com/prod/trial/lookup?upc={{1}}", .pick = "items[]" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://api.upcitemdb.com/prod/trial/search?s={{1}}", .pick = "items[]" } };
