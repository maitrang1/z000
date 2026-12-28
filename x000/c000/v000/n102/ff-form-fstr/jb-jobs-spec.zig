const reqs = @import("rq-reqs-make.zig"); pub const name = "ff-form-fstr"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "app.formester.com" }, .{ "form", "" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "send", .meth = .post, .help = "name mail text", .argn = 3, .urlz = "https://{{c.host}}/api/forms/{{c.form}}/submissions", .body = "name={{1}}&email={{2}}&message={{3}}", .kind = .form, .live = true } };
