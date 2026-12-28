const reqs = @import("rq-reqs-make.zig"); pub const name = "sp-stok-pand"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "code", .meth = .emit, .help = "symb srcz from", .argn = 3, .body = "from pandas_datareader import data\nprint(data.DataReader(\"{{1}}\", \"{{2}}\", start=\"{{3}}\").tail())\n", .kind = .text } };
