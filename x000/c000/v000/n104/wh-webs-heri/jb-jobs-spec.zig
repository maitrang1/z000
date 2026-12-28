const reqs = @import("rq-reqs-make.zig"); pub const name = "wh-webs-heri"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "127.0.0.1:8443" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "list", .meth = .emit, .body = "curl -k -u admin --anyauth -H \"Accept: application/xml\" https://127.0.0.1:8443/engine\n", .kind = .text }, .{ .name = "make", .meth = .emit, .help = "jobz", .argn = 1, .body = "curl -k -u admin --anyauth -d \"createpath={{1}}&action=create\" https://127.0.0.1:8443/engine\n", .kind = .text }, .{ .name = "runz", .meth = .emit, .help = "jobz", .argn = 1, .body = "curl -k -u admin --anyauth -d \"action=launch\" https://127.0.0.1:8443/engine/job/{{1}}\n", .kind = .text } };
