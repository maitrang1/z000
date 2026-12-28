const reqs = @import("rq-reqs-make.zig"); pub const name = "vdc-vide-data-clou"; pub const hint = " - put the Cloudinary API key and secret as KEY:SECRET in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "name", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.cloudinary.com/v1_1/{{c.name}}/ping", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.cloudinary.com/v1_1/{{c.name}}/resources/video", .pick = "resources[]" }, .{ .name = "info", .meth = .get, .help = "idnt", .argn = 1, .urlz = "https://api.cloudinary.com/v1_1/{{c.name}}/resources/video/upload/{{p1}}" } };
