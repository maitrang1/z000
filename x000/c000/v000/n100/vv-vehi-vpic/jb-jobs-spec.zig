const reqs = @import("rq-reqs-make.zig"); pub const name = "vv-vehi-vpic"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "vpic.nhtsa.dot.gov" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/vehicles/GetAllMakes?format=json", .say = "up" }, .{ .name = "vinz", .meth = .get, .help = "vin", .argn = 1, .urlz = "https://{{c.host}}/api/vehicles/DecodeVinValues/{{1}}?format=json", .pick = "Results[]" } };
