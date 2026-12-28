const reqs = @import("rq-reqs-make.zig"); pub const name = "pp-paym-pinp"; pub const hint = " - put secretkey: (key then a colon) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "test-api.pinpayments.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/1/balance", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/1/charges" }, .{ .name = "getz", .meth = .get, .help = "id", .argn = 1, .urlz = "https://{{c.host}}/1/charges/{{1}}" } };
