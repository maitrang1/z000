const reqs = @import("rq-reqs-make.zig"); pub const name = "dp-desi-pncl"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .emit, .help = "title button-label", .argn = 2, .body = "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"360\" height=\"640\" fill=\"none\" stroke=\"black\"><rect x=\"1\" y=\"1\" width=\"358\" height=\"638\"/><text x=\"20\" y=\"40\" fill=\"black\" stroke=\"none\">{{1}}</text><rect x=\"20\" y=\"560\" width=\"320\" height=\"48\"/><text x=\"40\" y=\"590\" fill=\"black\" stroke=\"none\">{{2}}</text></svg>\n", .kind = .text } };
