const reqs = @import("rq-reqs-make.zig"); pub const name = "td-text-dand"; pub const hint = " - put a Dandelion token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.dandelion.eu" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/datatxt/li/v1/?text=hello&token={{k}}", .say = "up" }, .{ .name = "enti", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/datatxt/nex/v1/?text={{1}}&token={{k}}", .pick = "annotations[].title" }, .{ .name = "lang", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/datatxt/li/v1/?text={{1}}&token={{k}}", .pick = "detectedLangs[]" } };
