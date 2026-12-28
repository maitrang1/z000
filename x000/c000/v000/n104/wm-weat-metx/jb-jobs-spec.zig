const reqs = @import("rq-reqs-make.zig"); pub const name = "wm-weat-metx"; pub const hint = " - put the Meteosource API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.meteosource.com/api/v1/free/find_places?text=London&key={{k}}", .say = "up" }, .{ .name = "find", .meth = .get, .help = "name", .argn = 1, .urlz = "https://www.meteosource.com/api/v1/free/find_places?text={{1}}&key={{k}}" }, .{ .name = "fore", .meth = .get, .help = "plac", .argn = 1, .urlz = "https://www.meteosource.com/api/v1/free/point?place_id={{1}}&sections=current,daily&units=metric&key={{k}}" } };
