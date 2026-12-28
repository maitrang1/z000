const reqs = @import("rq-reqs-make.zig"); pub const name = "cm-comp-mcai"; pub const hint = " - put a data.gov.in API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.data.gov.in" }, .{ "rsrc", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/resource/{{c.rsrc}}?api-key={{k}}&format=json&limit=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "cin", .argn = 1, .urlz = "https://{{c.host}}/resource/{{c.rsrc}}?api-key={{k}}&format=json&filters[CIN]={{1}}", .pick = "records" } };
