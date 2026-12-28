const reqs = @import("rq-reqs-make.zig"); pub const name = "th-trns-hktd"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "data.etabus.gov.hk" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/transport/kmb/route/1/outbound/1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v1/transport/kmb/route/", .pick = "data[].route" }, .{ .name = "etaz", .meth = .get, .help = "stop-id", .argn = 1, .urlz = "https://{{c.host}}/v1/transport/kmb/stop-eta/{{1}}", .pick = "data[].eta" } };
