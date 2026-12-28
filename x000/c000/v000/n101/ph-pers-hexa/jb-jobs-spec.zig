const reqs = @import("rq-reqs-make.zig"); pub const name = "ph-pers-hexa"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "hexaco.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "link", .meth = .emit, .body = "https://hexaco.org/hexaco-inventory\nhttps://hexaco.org/hexaco-online\n", .kind = .text }, .{ .name = "shee", .meth = .emit, .help = "name", .argn = 1, .body = "name,honesty,emotionality,extraversion,agreeableness,conscientiousness,openness\n\"{{1}}\",,,,,,\n", .kind = .text } };
