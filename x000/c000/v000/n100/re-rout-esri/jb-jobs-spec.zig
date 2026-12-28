const reqs = @import("rq-reqs-make.zig"); pub const name = "re-rout-esri"; pub const hint = " - put the ArcGIS API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://route-api.arcgis.com/arcgis/rest/services/World/Route/NAServer/Route_World?f=json&token={{k}}", .say = "up" }, .{ .name = "rout", .meth = .get, .help = "from dest", .argn = 2, .urlz = "https://route-api.arcgis.com/arcgis/rest/services/World/Route/NAServer/Route_World/solve?f=json&token={{k}}&stops={{1}};{{2}}" } };
