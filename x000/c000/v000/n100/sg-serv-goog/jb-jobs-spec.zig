const reqs = @import("rq-reqs-make.zig"); pub const name = "sg-serv-goog"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "depl", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://script.google.com/macros/s/{{c.depl}}/exec", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "quer", .argn = 1, .urlz = "https://script.google.com/macros/s/{{c.depl}}/exec?q={{1}}" }, .{ .name = "send", .meth = .post, .help = "json", .argn = 1, .urlz = "https://script.google.com/macros/s/{{c.depl}}/exec", .body = "{{j1}}", .kind = .json, .live = true } };
