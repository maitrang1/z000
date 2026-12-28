const reqs = @import("rq-reqs-make.zig"); pub const name = "st-stok-tush"; pub const hint = " - put a Tushare token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.tushare.pro" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "list", .meth = .post, .urlz = "https://{{c.host}}/", .body = "{\"api_name\":\"stock_basic\",\"token\":\"{{k}}\",\"params\":{\"list_status\":\"L\"},\"fields\":\"ts_code,name\"}", .kind = .json }, .{ .name = "dayz", .meth = .post, .help = "code", .argn = 1, .urlz = "https://{{c.host}}/", .body = "{\"api_name\":\"daily\",\"token\":\"{{k}}\",\"params\":{\"ts_code\":\"{{1}}\"}}", .kind = .json } };
