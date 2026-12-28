const reqs = @import("rq-reqs-make.zig"); pub const name = "mv-malw-viru"; pub const hint = " - put the VirusTotal API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-apikey", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.virustotal.com/api/v3/ip_addresses/1.1.1.1", .say = "up" }, .{ .name = "file", .meth = .get, .help = "hash", .argn = 1, .urlz = "https://www.virustotal.com/api/v3/files/{{1}}", .pick = "data.attributes.last_analysis_stats" }, .{ .name = "site", .meth = .get, .help = "name", .argn = 1, .urlz = "https://www.virustotal.com/api/v3/domains/{{1}}", .pick = "data.attributes.last_analysis_stats" } };
