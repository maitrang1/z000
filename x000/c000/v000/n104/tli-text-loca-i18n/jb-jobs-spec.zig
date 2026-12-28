const reqs = @import("rq-reqs-make.zig"); pub const name = "tli-text-loca-i18n"; pub const hint = " - put the i18nexus API key and personal token as KEY:TOKEN in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k2}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.i18nexus.com/project_resources/languages.json?api_key={{k1}}", .say = "up" }, .{ .name = "tran", .meth = .get, .help = "lang", .argn = 1, .urlz = "https://api.i18nexus.com/project_resources/translations/{{1}}.json?api_key={{k1}}" } };
