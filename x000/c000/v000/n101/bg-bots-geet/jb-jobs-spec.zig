const reqs = @import("rq-reqs-make.zig"); pub const name = "bg-bots-geet"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "gcaptcha4.geetest.com" }, .{ "capt", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://static.geetest.com/v4/gt4.js", .say = "up" }, .{ .name = "chek", .meth = .post, .help = "lotn outp pass time sign", .argn = 5, .urlz = "https://{{c.host}}/validate?captcha_id={{c.capt}}", .body = "lot_number={{1}}&captcha_output={{2}}&pass_token={{3}}&gen_time={{4}}&sign_token={{5}}", .kind = .form } };
