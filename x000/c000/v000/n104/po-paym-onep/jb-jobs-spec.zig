const reqs = @import("rq-reqs-make.zig"); pub const name = "po-paym-onep"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "link", .meth = .emit, .body = "https://onepay.vn/\n", .kind = .text }, .{ .name = "form", .meth = .emit, .help = "mrch txnz cent", .argn = 3, .body = "vpc_Version=2\nvpc_Command=pay\nvpc_Merchant={{1}}\nvpc_MerchTxnRef={{2}}\nvpc_Amount={{3}}\nvpc_Currency=VND\n", .kind = .text } };
