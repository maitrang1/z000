const reqs = @import("rq-reqs-make.zig"); pub const name = "qi-quot-imgf"; pub const hint = " - put the Imgflip account password in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.imgflip.com" }, .{ "user", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/get_memes", .pick = "data.memes[].id" }, .{ .name = "make", .meth = .post, .help = "tmpl top bott", .argn = 3, .urlz = "https://{{c.host}}/caption_image", .body = "template_id={{1}}&username={{c.user}}&password={{k}}&text0={{2}}&text1={{3}}", .kind = .form, .pick = "data.url", .live = true } };
