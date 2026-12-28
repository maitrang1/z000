const reqs = @import("rq-reqs-make.zig"); pub const name = "in-icon-noun"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "srch", .meth = .emit, .help = "word", .argn = 1, .body = "curl --oauth1 --user \"$NOUN_KEY:$NOUN_SECRET\" \"https://api.thenounproject.com/v2/icon?query={{1}}&limit=10\"\n", .kind = .text }, .{ .name = "getz", .meth = .emit, .help = "iden", .argn = 1, .body = "curl --oauth1 --user \"$NOUN_KEY:$NOUN_SECRET\" \"https://api.thenounproject.com/v2/icon/{{1}}\"\n", .kind = .text } };
