const reqs = @import("rq-reqs-make.zig"); pub const name = "dc-disa-calf"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://incidents.fire.ca.gov/umbraco/api/IncidentApi/List?inactive=false", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://incidents.fire.ca.gov/umbraco/api/IncidentApi/List?inactive=false" }, .{ .name = "geoj", .meth = .get, .urlz = "https://incidents.fire.ca.gov/umbraco/api/IncidentApi/GeoJsonList?inactive=false" } };
