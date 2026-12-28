const reqs = @import("rq-reqs-make.zig"); pub const name = "vt-vehi-tesl"; pub const hint = " - put a Tesla Fleet API access token with owner consent in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "fleet-api.prd.na.vn.cloud.tesla.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/1/users/region", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/1/vehicles", .pick = "response" }, .{ .name = "data", .meth = .get, .help = "vinz", .argn = 1, .urlz = "https://{{c.host}}/api/1/vehicles/{{1}}/vehicle_data", .pick = "response" } };
