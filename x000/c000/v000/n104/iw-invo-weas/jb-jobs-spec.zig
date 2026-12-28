const reqs = @import("rq-reqs-make.zig"); pub const name = "iw-invo-weas"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "page", .meth = .emit, .help = "numb clnt totl", .argn = 3, .body = "<!doctype html><meta charset=\"utf-8\"><style>body{font-family:sans-serif}td{padding:4px 12px}</style><h1>Invoice {{1}}</h1><p>Bill to: {{2}}</p><table><tr><td>Total</td><td>{{3}}</td></tr></table>\n", .kind = .text }, .{ .name = "comd", .meth = .emit, .help = "srcz dest", .argn = 2, .body = "weasyprint \"{{1}}\" \"{{2}}\"\n", .kind = .text } };
