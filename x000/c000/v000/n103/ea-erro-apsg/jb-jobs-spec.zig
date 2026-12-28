const reqs = @import("rq-reqs-make.zig"); pub const name = "ea-erro-apsg"; pub const hint = " - put your personal API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "appsignal.com" }, .{ "appz", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/{{c.appz}}/markers.json?token={{k}}", .say = "up" }, .{ .name = "errs", .meth = .get, .urlz = "https://{{c.host}}/api/{{c.appz}}/samples/errors.json?limit=20&token={{k}}", .pick = "log_entries[]" } };
