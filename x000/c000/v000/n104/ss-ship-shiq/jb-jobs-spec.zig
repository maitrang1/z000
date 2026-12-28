const reqs = @import("rq-reqs-make.zig"); pub const name = "ss-ship-shiq"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "head", .meth = .emit, .body = "name,address,city,postcode,country,weight\n", .kind = .text }, .{ .name = "rowz", .meth = .emit, .help = "name addr city post land gram", .argn = 6, .body = "\"{{1}}\",\"{{2}}\",\"{{3}}\",\"{{4}}\",\"{{5}}\",{{6}}\n", .kind = .text } };
