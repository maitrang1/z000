const reqs = @import("rq-reqs-make.zig"); pub const name = "mg-maps-gmap"; pub const hint = " - put a Google Maps Platform API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "maps.googleapis.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/maps/api/staticmap?center=Hanoi&zoom=4&size=100x100&key={{k}}", .say = "up" }, .{ .name = "pull", .meth = .get, .help = "place zoom out.png", .argn = 3, .urlz = "https://{{c.host}}/maps/api/staticmap?center={{1}}&zoom={{2}}&size=640x640&key={{k}}", .save = 3 } };
