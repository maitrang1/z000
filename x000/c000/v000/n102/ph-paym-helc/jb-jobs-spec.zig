const reqs = @import("rq-reqs-make.zig"); pub const name = "ph-paym-helc"; pub const hint = " - put the Helcim API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "api-token", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.helcim.com/v2/connection-test", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.helcim.com/v2/card-transactions" }, .{ .name = "cust", .meth = .get, .urlz = "https://api.helcim.com/v2/customers" } };
