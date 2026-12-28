const reqs = @import("rq-reqs-make.zig"); pub const name = "dc-disa-cwfi"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "cwfis.cfs.nrcan.gc.ca" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/geoserver/public/wfs?service=WFS&version=2.0.0&request=GetFeature&typeNames=public:activefires_current&count=1&outputFormat=application/json", .say = "up" }, .{ .name = "fire", .meth = .get, .urlz = "https://{{c.host}}/geoserver/public/wfs?service=WFS&version=2.0.0&request=GetFeature&typeNames=public:activefires_current&count=50&outputFormat=application/json" } };
