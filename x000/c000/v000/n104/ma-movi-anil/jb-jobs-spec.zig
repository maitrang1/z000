const reqs = @import("rq-reqs-make.zig"); pub const name = "ma-movi-anil"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .post, .urlz = "https://graphql.anilist.co/", .body = "{\"query\":\"{Media(id:1){id}}\"}", .kind = .json, .say = "up" }, .{ .name = "find", .meth = .post, .help = "word", .argn = 1, .urlz = "https://graphql.anilist.co/", .body = "{\"query\":\"query($s:String){Page(perPage:10){media(search:$s,type:ANIME,format:MOVIE){id title{romaji}}}}\",\"variables\":{\"s\":\"{{1}}\"}}", .kind = .json, .pick = "data.Page.media[]" } };
