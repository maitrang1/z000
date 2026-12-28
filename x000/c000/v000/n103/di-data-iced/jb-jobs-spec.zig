const reqs = @import("rq-reqs-make.zig"); pub const name = "di-data-iced"; pub const hint = " - put email:access_password in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "webdav.icedrive.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "pull", .meth = .get, .help = "name out-file", .argn = 2, .urlz = "https://{{c.host}}/{{p1}}", .save = 2 }, .{ .name = "push", .meth = .put, .help = "name file", .argn = 2, .urlz = "https://{{c.host}}/{{p1}}", .body = "2", .kind = .file, .live = true, .say = "ok" } };
