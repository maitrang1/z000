const reqs = @import("rq-reqs-make.zig"); pub const name = "pf-phot-flic"; pub const hint = " - put the Flickr API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.flickr.com/services/rest/?method=flickr.test.echo&api_key={{k}}&format=json&nojsoncallback=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://api.flickr.com/services/rest/?method=flickr.photos.search&api_key={{k}}&text={{1}}&per_page=20&format=json&nojsoncallback=1", .pick = "photos.photo[]" } };
