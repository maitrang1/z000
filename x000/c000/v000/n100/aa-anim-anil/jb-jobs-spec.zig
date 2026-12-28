const reqs = @import("rq-reqs-make.zig"); pub const name = "aa-anim-anil"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "graphql.anilist.co" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .post, .urlz = "https://{{c.host}}/", .body = "{\"query\":\"{Media(id:1){id}}\"}", .kind = .json, .say = "up" }, .{ .name = "find", .meth = .post, .help = "title", .argn = 1, .urlz = "https://{{c.host}}/", .body = "{\"query\":\"query($s:String){Page(perPage:20){media(search:$s,type:ANIME){title{romaji}}}}\",\"variables\":{\"s\":\"{{1}}\"}}", .kind = .json, .pick = "data.Page.media[].title.romaji" } };
