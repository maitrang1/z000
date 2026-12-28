const reqs = @import("rq-reqs-make.zig"); pub const name = "pc-paym-chec"; pub const hint = " - put the Checkout.com secret key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.sandbox.checkout.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/workflows", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/payments/{{1}}" }, .{ .name = "make", .meth = .post, .help = "json", .argn = 1, .urlz = "https://{{c.host}}/payment-links", .body = "{{j1}}", .kind = .json, .live = true } };
