const reqs = @import("rq-reqs-make.zig"); pub const name = "vs-vehi-stat"; pub const hint = " - put the Vegvesen API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "SVV-Authorization", "Apikey {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://akfell-datautlevering.atlas.vegvesen.no/enkeltoppslag/kjoretoydata?kjennemerke=EL12345", .say = "up" }, .{ .name = "look", .meth = .get, .help = "plat", .argn = 1, .urlz = "https://akfell-datautlevering.atlas.vegvesen.no/enkeltoppslag/kjoretoydata?kjennemerke={{1}}" } };
