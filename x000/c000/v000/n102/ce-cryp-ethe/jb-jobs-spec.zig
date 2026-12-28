const reqs = @import("rq-reqs-make.zig"); pub const name = "ce-cryp-ethe"; pub const hint = " - put the Etherscan API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.etherscan.io/v2/api?chainid=1&module=stats&action=ethprice&apikey={{k}}", .say = "up" }, .{ .name = "pric", .meth = .get, .urlz = "https://api.etherscan.io/v2/api?chainid=1&module=stats&action=ethprice&apikey={{k}}", .pick = "result" }, .{ .name = "bala", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://api.etherscan.io/v2/api?chainid=1&module=account&action=balance&address={{1}}&apikey={{k}}", .pick = "result" } };
