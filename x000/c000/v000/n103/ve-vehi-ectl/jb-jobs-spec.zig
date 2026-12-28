const reqs = @import("rq-reqs-make.zig"); pub const name = "ve-vehi-ectl"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.e-control.at" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/sprit/1.0/ping", .say = "up" }, .{ .name = "near", .meth = .get, .help = "lat lon DIE-or-SUP", .argn = 3, .urlz = "https://{{c.host}}/sprit/1.0/search/gas-stations/by-address?latitude={{1}}&longitude={{2}}&fuelType={{3}}&includeClosed=false", .pick = "[].name" } };
