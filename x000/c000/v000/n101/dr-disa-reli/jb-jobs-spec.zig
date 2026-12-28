const reqs = @import("rq-reqs-make.zig"); pub const name = "dr-disa-reli"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.reliefweb.int" }, .{ "appn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/disasters?appname={{c.appn}}&limit=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v2/disasters?appname={{c.appn}}&limit=20&sort[]=date:desc&profile=list" }, .{ .name = "srch", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/v2/reports?appname={{c.appn}}&limit=10&query[value]={{1}}" } };
