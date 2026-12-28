const reqs = @import("rq-reqs-make.zig"); pub const name = "sp-ship-pira"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "head", .meth = .emit, .body = "Name,Address 1,City,State,Zip,Country,Weight (oz)\n", .kind = .text }, .{ .name = "rowz", .meth = .emit, .help = "name addr city stat zipz land ozzz", .argn = 7, .body = "\"{{1}}\",\"{{2}}\",\"{{3}}\",\"{{4}}\",\"{{5}}\",\"{{6}}\",{{7}}\n", .kind = .text } };
