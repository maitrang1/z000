const reqs = @import("rq-reqs-make.zig"); pub const name = "to-trns-osky"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "opensky-network.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/states/all?lamin=10&lomin=106&lamax=11&lomax=107", .say = "up" }, .{ .name = "area", .meth = .get, .help = "lat1 lon1 lat2 lon2", .argn = 4, .urlz = "https://{{c.host}}/api/states/all?lamin={{1}}&lomin={{2}}&lamax={{3}}&lomax={{4}}", .pick = "states[]" } };
