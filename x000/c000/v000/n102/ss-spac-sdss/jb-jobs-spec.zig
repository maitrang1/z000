const reqs = @import("rq-reqs-make.zig"); pub const name = "ss-spac-sdss"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://skyserver.sdss.org/dr18/SkyServerWS/SearchTools/SqlSearch?cmd=select+top+1+ra+from+PhotoObj&format=json", .say = "up" }, .{ .name = "find", .meth = .get, .help = "quer", .argn = 1, .urlz = "https://skyserver.sdss.org/dr18/SkyServerWS/SearchTools/SqlSearch?cmd={{1}}&format=json" }, .{ .name = "near", .meth = .get, .help = "raaz decz", .argn = 2, .urlz = "https://skyserver.sdss.org/dr18/SkyServerWS/SearchTools/RadialSearch?ra={{1}}&dec={{2}}&radius=1&format=json" } };
