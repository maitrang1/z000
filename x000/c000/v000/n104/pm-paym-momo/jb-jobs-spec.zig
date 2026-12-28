const reqs = @import("rq-reqs-make.zig"); pub const name = "pm-paym-momo"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "test-payment.momo.vn" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "docs", .meth = .emit, .body = "https://developers.momo.vn/v3/docs/payment/api/wallet/onetime", .kind = .text } };
