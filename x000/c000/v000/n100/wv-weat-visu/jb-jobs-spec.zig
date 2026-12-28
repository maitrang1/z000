const reqs = @import("rq-reqs-make.zig"); pub const name = "wv-weat-visu"; pub const hint = " - put the Visual Crossing API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://weather.visualcrossing.com/VisualCrossingWebServices/rest/services/timeline/London/today?include=current&key={{k}}", .say = "up" }, .{ .name = "fore", .meth = .get, .help = "city", .argn = 1, .urlz = "https://weather.visualcrossing.com/VisualCrossingWebServices/rest/services/timeline/{{1}}?unitGroup=metric&include=days&key={{k}}", .pick = "days[]" } };
