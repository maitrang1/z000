const reqs = @import("rq-reqs-make.zig"); pub const name = "rg-rout-grap"; pub const hint = " - put a GraphHopper API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "graphhopper.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/1/geocode?q=Hanoi&limit=1&key={{k}}", .say = "up" }, .{ .name = "rout", .meth = .get, .help = "from dest prof", .argn = 3, .urlz = "https://{{c.host}}/api/1/route?point={{1}}&point={{2}}&profile={{3}}&points_encoded=false&key={{k}}", .pick = "paths" } };
