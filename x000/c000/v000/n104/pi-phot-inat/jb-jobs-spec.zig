const reqs = @import("rq-reqs-make.zig"); pub const name = "pi-phot-inat"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.inaturalist.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/observations?per_page=1", .say = "up" }, .{ .name = "srch", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/v1/observations?taxon_name={{1}}&photo_license=cc0,cc-by&photos=true&per_page=10", .pick = "results[].photos[].url" } };
