const reqs = @import("rq-reqs-make.zig"); pub const name = "ac-airq-cpcb"; pub const hint = " - put a data.gov.in key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.data.gov.in" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/resource/3b01bcb8-0b14-4abf-b6f2-c1bfb384ba69?api-key={{k}}&format=json&limit=1", .say = "up" }, .{ .name = "city", .meth = .get, .help = "city", .argn = 1, .urlz = "https://{{c.host}}/resource/3b01bcb8-0b14-4abf-b6f2-c1bfb384ba69?api-key={{k}}&format=json&limit=50&filters%5Bcity%5D={{1}}", .pick = "records[]" } };
