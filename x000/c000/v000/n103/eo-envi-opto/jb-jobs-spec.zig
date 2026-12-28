const reqs = @import("rq-reqs-make.zig"); pub const name = "eo-envi-opto"; pub const hint = " - put an OpenTopography key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "portal.opentopography.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/API/otCatalog?productFormat=Raster&minx=0&miny=0&maxx=1&maxy=1&detail=false&outputFormat=json", .say = "up" }, .{ .name = "elev", .meth = .get, .help = "south north west east out-file", .argn = 5, .urlz = "https://{{c.host}}/API/globaldem?demtype=SRTMGL3&south={{1}}&north={{2}}&west={{3}}&east={{4}}&outputFormat=AAIGrid&API_Key={{k}}", .save = 5 } };
